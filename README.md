# homeyer_rainbow (MATLAB)

MATLAB port of the **HomeyerRainbow** colormap, developed by Cameron Homeyer
(with Bobby Jackson) for Py-ART and now distributed in
[cmweather](https://github.com/openradar/cmweather).
The function reproduces `yuv_rainbow_24(15)` from cmweather: 15 nodes built in
YUV space, converted to RGB, clipped to [0, 1] and linearly interpolated.

## Usage

```matlab
colormap(homeyer_rainbow)        % 256 colours
colormap(homeyer_rainbow(20))    % 20 discrete colours
```

## Credit

If you use it in a publication, please cite Py-ART:

Helmus, J.J., Collis, S.M., 2016. The Python ARM Radar Toolkit (Py-ART),
a library for working with weather radar data in the Python programming
language. Journal of Open Research Software 4(1), e25. doi:10.5334/jors.119

## License

MIT. See `LICENSE`. The original cmweather code is © 2023 Open Radar Community (MIT).
