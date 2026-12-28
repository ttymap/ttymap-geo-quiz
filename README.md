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

ttymap fetches this plugin by default, at the tag it names, so there is
nothing to do; ttymap 0.13.0 and earlier ship their own copy.

To turn it off, declare it disabled in your `init.lua`:

```lua
require("ttymap.pack").setup({
    { "ttymap/ttymap-geo-quiz", enabled = false },
})
```

Versions:

- v2.2.0 gives its commands ids, so a key can be bound to them, and needs
  ttymap v0.10.0 or later.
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

The commands have no keys of their own. To start one with a key, bind it
to its id, `geo_quiz_easy` or `geo_quiz_hard`, in your `init.lua`:

```lua
ttymap.keymap.set("geo_quiz_easy", "y")
ttymap.keymap.set("geo_quiz_hard", "Y")
```

## License

Dual-licensed under either of

- Apache License, Version 2.0 ([LICENSE-APACHE](LICENSE-APACHE) or <http://www.apache.org/licenses/LICENSE-2.0>)
- MIT license ([LICENSE-MIT](LICENSE-MIT) or <https://opensource.org/licenses/MIT>)

at your option.
