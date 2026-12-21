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

ttymap fetches its own copy of geo_quiz by default, so there is nothing to
do. This repository is where the plugin will live once ttymap's plugins move
out of its main repository.

Versions:

- v2.1.0 keeps its own list of cities and needs ttymap v0.10.0 or later.
- v2.0.0 needs `ttymap.cities`, which ttymap v0.10.0 removed; use v2.1.0.
- v1.0.0 is for ttymap v0.9.0.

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
