# ttymap-geo-quiz

A geography game for [ttymap](https://github.com/Kohei-Wada/ttymap): find the
city before time runs out.

A city pops up and you have 30 seconds to pan and zoom the map so that its
center lands as close to the city as you can. Then the camera flies out to show
your guess and the real city, with ◎ markers and a line between them. The score
is the total error in km, so lower is better.

- **Geo quiz · easy** shows the city and its country.
- **Geo quiz · hard** shows only the city, and hides the names on the map.

![A round: find Amsterdam](assets/round.png)

![The reveal: 28 km off](assets/reveal.png)

## Install

ttymap after v0.9.0 fetches this plugin by default, so there is nothing to do.
Up to v0.9.0 it comes with ttymap itself.

To choose your plugins, declare this repository in your `init.lua`:

```lua
require("ttymap.pack").setup({
    { "ttymap/ttymap-geo-quiz", version = "v2.1.0", plugins = { "geo_quiz" } },
})
```

v2.0.0 and later need a ttymap newer than v0.9.0; with v0.9.0, use `v1.0.0`.
From v2.1.0 the plugin brings its own cities, as ttymap no longer has
`ttymap.cities`.

Your declaration replaces ttymap's default one and is recorded in your
`pack-lock.json`. See ttymap's
[configuration guide](https://github.com/Kohei-Wada/ttymap/blob/main/docs/configuration.md#choosing-plugins).

The plugin uses ttymap's `ttymap.window` and `ttymap.map`, and keeps its
own list of cities.

## Keys

Open the palette with `:` and run **Geo quiz · easy** or **Geo quiz · hard**.

| Key | Action |
|---|---|
| `hjkl`, arrows, mouse, `+` `-` | pan and zoom: move the map center onto the city |
| `Enter` | lock your guess; after the reveal, start the next round |
| `q`, `Esc` | quit |

Running the palette command again while the quiz is open closes it.

## License

Dual-licensed under either of

- Apache License, Version 2.0 ([LICENSE-APACHE](LICENSE-APACHE) or <http://www.apache.org/licenses/LICENSE-2.0>)
- MIT license ([LICENSE-MIT](LICENSE-MIT) or <https://opensource.org/licenses/MIT>)

at your option.
