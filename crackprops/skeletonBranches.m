function [branches, junction] = skeletonBranches(skel)
% SKELETONBRANCHES Splits a skeleton into branches, each ordered end to end.
%
% Inputs:
%   skel      - Binary skeleton image.
%
% Outputs:
%   branches  - Cell array of column vectors. Each vector lists the pixels of
%               one branch in order along the branch, as positions in find(skel).
%               Every skeleton pixel is in exactly one branch.
%   junction  - True for each pixel of find(skel) that is a junction.
%
% A junction pixel (three or more neighbours) splits the skeleton. It is added
% to the longest branch that touches it.

    [r, c] = find(skel);
    r = r(:); c = c(:);
    n = numel(r);

    % Position in find(skel) of every pixel, with a border of zeros
    pos = zeros(size(skel) + 2);
    p = sub2ind(size(pos), r + 1, c + 1);
    pos(p) = 1:n;
    down = 1; right = size(pos, 1);

    % Connect neighbours. A diagonal counts only if no pixel joins the two
    % by horizontal and vertical steps, so a stair step is not a junction.
    s = zeros(0, 1); t = zeros(0, 1);
    for step = [down, right]
        q = reshape(pos(p + step), [], 1);
        s = [s; find(q)]; t = [t; q(q > 0)]; %#ok<AGROW>
    end
    for side = [down, -down]
        q = reshape(pos(p + side + right), [], 1);
        beside = reshape(pos(p + side) + pos(p + right), [], 1);
        ok = q > 0 & beside == 0;
        s = [s; find(ok)]; t = [t; q(ok)]; %#ok<AGROW>
    end

    % Remove the junctions, then reattach each to its longest branch
    junction = accumarray([s; t], 1, [n, 1]) >= 3;
    keep = ~junction(s) & ~junction(t);
    label = reshape(conncomp(graph(s(keep), t(keep), [], n)), [], 1);
    len = accumarray(label, 1);
    from = [s; t]; to = [t; s];
    s = s(keep); t = t(keep);
    for j = reshape(find(junction), 1, [])
        nb = to(from == j);
        nb = nb(~junction(nb));
        if ~isempty(nb)
            [~, k] = max(len(label(nb)));
            s(end+1, 1) = j; t(end+1, 1) = nb(k); %#ok<AGROW>
        end
    end

    % Walk each branch from one end (any pixel if it is a closed loop)
    G = graph(s, t, [], n);
    parts = conncomp(G, 'OutputForm', 'cell');
    deg = degree(G);
    branches = cell(numel(parts), 1);
    for i = 1:numel(parts)
        nodes = parts{i};
        first = nodes(find(deg(nodes) <= 1, 1));
        if isempty(first)
            first = nodes(1);
        end
        branches{i} = dfsearch(G, first);
    end
end
