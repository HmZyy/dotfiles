# dotfiles

$HOME sweet $HOME

To create symlinks :

```
stow -t $HOME .
```

Current setup: [Omarchy](https://omarchy.org/) (Hyprland Lua config in
`.config/hypr`, shell/bar/hooks/themes in `.config/omarchy`).

`legacy/` holds the old HyDE / i3 / awesome configs for reference. It is
excluded from stow via `.stow-local-ignore`.
