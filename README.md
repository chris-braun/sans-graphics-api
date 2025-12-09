# Sans Graphics API

Generates a shader animation on the CPU and writes the raw bytes for each frame directly to disk. Pure math + code. SANS GRAPHICS API. Finally, a little `ffmpeg` magic is used to bring it all together. Cowboy style. 🤠 Just like mother nature intended.

I saw Tsoding do this [on YouTube](https://www.youtube.com/watch?v=xNX9H_ZkfNE).

![shader output](docs/screenshot.png "Shader Output")

If you watch the video, Tsoding has to write all of the GLSL code by hand. The joy of using Odin for this is that Odin comes with [GLSL math](https://pkg.odin-lang.org/core/math/linalg/glsl/) in the core library! Odin is underappreciated.

# Build

No binaries. You will need to build Sans Graphics API from source if you want to try it.

1. [Install Odin](https://odin-lang.org/docs/install/) if you haven't done so already

2. Clone this repository
```console
git clone https://github.com/chris-braun/sans-graphics-api.git
```

3. Run it with Odin
```console
cd sans-graphics-api
odin run .
```

# Notes

* [PPM spec](https://netpbm.sourceforge.net/doc/ppm.html) - see the section *Minimal Subset*
* `ffmpeg -i output-%02d.ppm -r 60 output.mp4`