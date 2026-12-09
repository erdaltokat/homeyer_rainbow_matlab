function cmap = homeyer_rainbow(n)
% HOMEYER_RAINBOW  HomeyerRainbow colormap (C. Homeyer; Py-ART / cmweather).
%   cmap = homeyer_rainbow(n) returns an n x 3 colormap (default n = 256).
%   Port of cmweather yuv_rainbow_24(15) (MIT, (c) 2023 Open Radar Community).
%   MATLAB port: Erdal Tokat, 2026. MIT licence.
if nargin < 1, n = 256; end
nc = 15;                                   % 15 nodes, as in Py-ART
p1 = linspace(0.8*pi, 1.8*pi, nc);
p2 = linspace(-0.33*pi, 0.33*pi, nc);
k  = floor(nc*2/5);
y  = [linspace(0.3,0.85,k), linspace(0.9,0.0,nc-k)];
u  = 0.40*sin(p1);
v  = 0.55*sin(p2) + 0.1;
M  = [1 0 1.13983; 1 -0.39465 -0.58060; 1 2.03211 0];   % YUV -> RGB
rgb = (M*[y; u; v])';                      % nc x 3 nodes
rgb = min(max(rgb,0),1);                   % clip to [0 1]
cmap = interp1(linspace(0,1,nc), rgb, linspace(0,1,n));
end
