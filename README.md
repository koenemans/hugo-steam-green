# Steam Green (2003)

A Hugo theme for a personal blog in olive green windows from 2003: hard edges, compact text and a touch of yellow.

![A post in the Steam Green theme: a header window with menu buttons, and a window with the text on a sunken dark green area](https://raw.githubusercontent.com/koenemans/hugo-steam-green/main/images/screenshot.png)

It is a layer on top of [Apprehension](https://github.com/koenemans/apprehension), which provides the semantic HTML. Steam Green adds a stylesheet, two font files and colors for code. There is no JavaScript.

It is a theme of its own because Apprehension has no styling at all, by design. Steam Green does not copy its templates: you install both, and improvements to Apprehension reach Steam Green too.

See the [example site](https://koenemans.github.io/hugo-steam-green/).

This is a fan-made style. It is not affiliated with Valve or Steam.

Requires [Hugo](https://gohugo.io/installation/) 0.160 or later.

## Installation

Install both themes next to each other:

```sh
git submodule add https://github.com/koenemans/apprehension.git themes/apprehension
git submodule add https://github.com/koenemans/hugo-steam-green.git themes/hugo-steam-green
```

Put Steam Green first in your `hugo.toml`:

```toml
theme = ['hugo-steam-green', 'apprehension']
```

Copy the Markdown settings, because Hugo does not take them from a theme:

```sh
cp -r themes/hugo-steam-green/exampleSite/config .
```

If you already have a `config` folder, add the settings to your own files instead.

For the settings, menus and writing tips, see the [README of Apprehension](https://github.com/koenemans/apprehension#settings).

## Your own changes

Create `assets/css/custom.css` in your site. The theme loads it after its own stylesheet. The colors and sizes are variables:

```css
:root {
  --maize-bright: #ffd866;
}
```

The variable names are at the top of [`steam-green.css`](assets/css/steam-green.css). Check the contrast again after you change a color.

## Example site

The example site shows the content of Apprehension's example site, plus a home page and a post about the design. Both themes must be next to each other, in folders named `apprehension` and `hugo-steam-green`. Run this from `hugo-steam-green`:

```sh
hugo server --source exampleSite --themesDir ../..
```

## Accessibility

The theme aims for WCAG 2.2 level AA. In the example site, text has a contrast of at least 4.5:1 and the focus ring at least 3:1. Pages fit on a screen 320 pixels wide; only a wide table scrolls sideways within its window. High contrast themes on Windows get real borders. The theme has not been tested with a screen reader yet.

## Testing

```sh
APPREHENSION=/path/to/apprehension VNU_JAR=/path/to/vnu.jar tests/test.sh
```

The script builds the example site and the test site of Apprehension, stops at any Hugo warning and validates the HTML with the [Nu HTML Checker](https://validator.github.io/validator/).

GitHub Actions runs this on every pull request and every push to `main`. If the repository is public and the test passes on `main`, the example site is published to GitHub Pages. For this, set the source to "GitHub Actions" under Settings > Pages.

## License

[MIT](LICENSE). The DejaVu fonts in `static/fonts` have [their own free license](static/fonts/DejaVu-LICENSE.txt).
