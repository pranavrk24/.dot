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

      theme = "TokyoNight";

      # background-opacity = 0.90;

      window-theme = "ghostty";
      window-save-state = "always";
      window-decoration = false;

      # Keybinds
      keybind = [
        "super+shift+r=reload_config"
        "ctrl+semicolon>escape=ignore"

        ## Tabs
        "ctrl+semicolon>c=new_tab"
        "ctrl+semicolon>n=next_tab"
        "ctrl+semicolon>p=previous_tab"
        "ctrl+semicolon>comma=prompt_tab_title"

        "super+shift+comma=move_tab:-1"
        "super+shift+period=move_tab:1"
        "super+shift+m=toggle_split_zoom"

        ## Splits
        "ctrl+h=goto_split:left"
        "ctrl+j=goto_split:bottom"
        "ctrl+k=goto_split:top"
        "ctrl+l=goto_split:right"
        "ctrl+semicolon>enter=new_split:auto"

        "ctrl+semicolon>shift+h=resize_split:left,40"
        "chain=activate_key_table:resize"
        "ctrl+semicolon>shift+l=resize_split:right,40"
        "chain=activate_key_table:resize"
        "ctrl+semicolon>shift+j=resize_split:down,40"
        "chain=activate_key_table:resize"
        "ctrl+semicolon>shift+k=resize_split:up,40"
        "chain=activate_key_table:resize"

        "resize/h=resize_split:left,40"
        "resize/l=resize_split:right,40"
        "resize/j=resize_split:down,40"
        "resize/k=resize_split:up,40"
        "resize/escape=deactivate_key_table"
        "resize/enter=deactivate_key_table"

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
