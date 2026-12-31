---
title: The Steam Green design
description: Olive green windows, hard edges and a touch of yellow, and how they became a blog theme.
date: 2026-12-31T12:00:00+01:00
toc: true
tags:
  - design
  - hugo
---

In September 2003 a green program appeared on many computers: compact windows, hard edges and a touch of yellow. Steam Green (2003) brings that feeling to a blog. It is a fan-made style and is not affiliated with Valve or Steam.

## Three greens

Three grounds make the picture, and there is no fourth.

| Name | Color | Where you see it |
| --- | --- | --- |
| Page | `#282e22` | Behind all windows |
| Surface | `#4c5844` | Windows and buttons |
| Inset | `#3e4637` | Lists and reading text |

Yellow is the only accent. It marks headings, the page you are on and the ring around whatever has the keyboard focus.

Some of the original colors have too little contrast for reading. The dim gray-green text and the yellow selection therefore have a lighter or darker counterpart here.

## One pixel of depth

There are no rounded corners, soft shadows or blur. All depth comes from an edge of one pixel, with the light at the top left:

```css
.raised {
  box-shadow:
    inset 1px 1px 0 #889180,
    inset -1px -1px 0 #282e22;
}
```

> What is raised can be pressed or stands out. What is sunken holds content.

Turn the two colors around and the same box is sunken. A button does exactly that while you press it.

## Small, compact letters

The letter is Tahoma. Phones and Linux do not have it, so they get DejaVu Sans Condensed, which looks very similar. Long text is a little larger than menus and lists, and a line is at most about 66 characters wide.

All sizes follow the font size that you set in your browser.

## From windows to a blog

The theme is a layer on top of [Apprehension](https://github.com/koenemans/apprehension), which takes care of the HTML and has no styling of its own. Steam Green adds:

1. one stylesheet
2. two font files
3. colors for code

Two things from the original design are missing on purpose: buttons to minimize and maximize a window. A blog has little use for them, and leaving them out means that the theme needs no JavaScript.

## Use it on your own blog

First follow [Installing the theme](/posts/installing-the-theme/) to set up Apprehension. Then add Steam Green next to it:

```sh
site=https://github.com
repo=$site/koenemans/hugo-steam-green.git
git submodule add $repo \
  themes/hugo-steam-green
```

Put it first in your `hugo.toml`:

```toml
theme = [
  'hugo-steam-green',
  'apprehension',
]
```

To change a color, create `assets/css/custom.css` in your own site. The theme loads it last:

```css
:root {
  --maize-bright: #ffd866;
}
```
