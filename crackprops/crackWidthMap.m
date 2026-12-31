function widthMap = crackWidthMap(binaryCrack, idx, crackWidth, pixelScale, smoothness)
% CRACKWIDTHMAP Interpolates the crack width smoothly over the whole crack area.
%
% Inputs:
%   binaryCrack  - Binary image where cracks are foreground (1) and background is 0.
%   idx          - Linear indices of the skeleton points.
%   crackWidth   - Crack width at each skeleton point. NaN values are ignored.
%   pixelScale   - Scaling factor from pixels to real-world units, as used for crackWidth.
%   smoothness   - Smoothing length in pixels. Larger is smoother (optional, default 5).
%
% Outputs:
%   widthMap     - Crack width at every crack pixel, NaN outside the crack.
%
% The map is the smoothest surface over the crack pixels that follows the measured
% widths. Only neighbouring crack pixels are linked, so values never spread across
% the background from one crack to another.
%
% Parts of the crack far from any measured width (e.g. pruned side branches) use the
% thickness of the largest circle that fits inside the crack there.

    if nargin < 5
        smoothness = 5;
    end
    BW = binaryCrack > 0;
    widthMap = nan(size(BW));
    if ~any(BW(:))
        return;
    end

    % Measured widths
    data = nan(size(BW));
    ok = ~isnan(crackWidth(:)) & reshape(BW(idx), [], 1);
    data(idx(ok)) = crackWidth(ok);
    measured = ~isnan(data);

    % Centerline points without a measured width nearby, i.e. farther from the closest
    % measured point than the crack is wide there
    center = bwmorph(BW, 'thin', Inf);
    if any(measured(:))
        [~, closest] = bwdist(measured);
        distance = bwdistgeodesic(BW, measured, 'quasi-euclidean');
        missing = center & distance > data(closest) / pixelScale;
    else
        missing = center;
    end

    % Their thickness is that of the largest circle inside the crack that contains them
    boundaryDistance = min(double(bwdist(~BW)), max(size(BW)));
    radius = crackThickness(boundaryDistance, find(missing));
    data(missing) = max(2 * radius - 1, 1) * pixelScale;

    % Link every crack pixel to its 8 neighbours (diagonals are weaker)
    n = nnz(BW);
    number = zeros(size(BW) + 2);
    inside = false(size(number));
    inside(2:end-1, 2:end-1) = BW;
    number(inside) = 1:n;
    p = find(inside);
    m = size(number, 1);
    s = []; t = []; v = [];
    offset = [1, m, m + 1, m - 1];
    weight = [2/3, 2/3, 1/6, 1/6];
    for k = 1:4
        q = reshape(number(p + offset(k)), [], 1);
        linked = find(q);
        s = [s; linked]; t = [t; q(linked)]; %#ok<AGROW>
        v = [v; repmat(weight(k), numel(linked), 1)]; %#ok<AGROW>
    end
    A = sparse([s; t], [t; s], [v; v], n, n);
    L = spdiags(full(sum(A, 2)), 0, n, n) - A;

    % Balance smoothness against the known widths. The number of crack pixels per
    % known width makes the smoothing length independent of the crack thickness.
    known = data(BW);
    hasData = ~isnan(known);
    known(~hasData) = 0;
    pull = (n / nnz(hasData)) / smoothness ^ 2;
    widthMap(BW) = (L + spdiags(pull * hasData, 0, n, n)) \ (pull * known);
end
