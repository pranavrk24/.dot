{ pkgs, ... }:

{
  programs.ghostty = {
    enable = true;

    settings = {
      # Fonts
      # font-family = "IoskeleyMono Nerd Font Mono";

      font-size = 14;

      font-thicken = true;

      window-inherit-font-size = true;

      mouse-hide-while-typing = true;

      theme = "Catppuccin Mocha";

      background-opacity = 0.90;

      window-theme = "ghostty";
      window-save-state = "always";
      window-decoration = false;

      # Keybinds
      keybind = [
        "super+shift+r=reload_config"
        ## Tabs
        "ctrl+;>c=new_tab"
        "ctrl+;>n=next_tab"
        "ctrl+;>p=previous_tab"

        "super+shift+comma=move_tab:-1"
        "super+shift+period=move_tab:1"
        "super+shift+m=toggle_split_zoom"

        ## Splits
        "ctrl+h=goto_split:left"
        "ctrl+j=goto_split:bottom"
        "ctrl+k=goto_split:top"
        "ctrl+l=goto_split:right"
        "ctrl+;>enter=new_split:auto"

        ## Clipboard
        "ctrl+shift+c=copy_to_clipboard"
        "ctrl+shift+v=paste_from_clipboard"
      ];

      # GTK
      gtk-single-instance = true;
      gtk-tabs-location = "bottom";
      gtk-wide-tabs = false;

      shell-integration-features = "cursor,sudo";
      copy-on-select = true;
    };
  };
}
