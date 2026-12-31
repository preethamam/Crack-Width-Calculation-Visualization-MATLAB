function radius = crackThickness(boundaryDistance, points)
% CRACKTHICKNESS Computes the local half thickness of the crack at given pixels.
%
% Inputs:
%   boundaryDistance  - Distance of each pixel to the nearest background pixel,
%                       bwdist(~binaryCrack).
%   points            - Linear indices of the crack pixels to compute.
%
% Outputs:
%   radius            - For each point, the radius in pixels of the largest circle that
%                       fits inside the crack and contains the point.
%
% Unlike the distance to the boundary, this does not shrink towards the edges and
% ends of the crack.

    [rows, cols] = size(boundaryDistance);
    reach = ceil(max(boundaryDistance(:)));
    radius = zeros(numel(points), 1);
    for i = 1:numel(points)
        [y, x] = ind2sub([rows, cols], points(i));
        yc = (max(y - reach, 1):min(y + reach, rows))';
        xc = max(x - reach, 1):min(x + reach, cols);
        r = boundaryDistance(yc, xc);
        contains = (yc - y) .^ 2 + (xc - x) .^ 2 < r .^ 2;
        radius(i) = max([0; reshape(r(contains), [], 1)]); % 0 if the point is not on the crack
    end
end
