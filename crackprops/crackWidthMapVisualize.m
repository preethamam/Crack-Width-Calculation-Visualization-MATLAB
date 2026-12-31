function fig = crackWidthMapVisualize(widthMap, background)
% CRACKWIDTHMAPVISUALIZE Shows the smooth crack width map in jet colors.
%
% Inputs:
%   widthMap    - Crack width at every crack pixel, NaN outside the crack (see crackWidthMap).
%   background  - Color outside the crack: 'black' (default) | 'white'.
%
% Outputs:
%   fig         - Figure handle.

    if nargin < 2
        background = 'black';
    end

    fig = figure;
    h = imagesc(widthMap);
    axis equal; axis tight;
    set(h, 'AlphaData', ~isnan(widthMap)); % Show the background outside the crack
    set(gca, 'Color', background, 'XTick', [], 'YTick', []);
    colormap(gca, jet(256));
    c = colorbar;
    c.Label.String = 'Crack Width';
    title('Smooth crack width map');
end
