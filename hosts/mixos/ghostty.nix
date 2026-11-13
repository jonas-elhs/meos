# TODO: global toggle_quick_terminal
{
  wrappers.ghostty = {
    enable = true;

    shaders = [
      ../../dotfiles/ghostty_cursor_warp.glsl
    ];

    settings = {
      theme = "system";
      font-size = 12;
      font-family = "Maple Mono NF";
      background-opacity = 0;

      window-padding-x = 10;
      window-padding-y = 10;
      window-padding-balance = true;

      adjust-cursor-thickness = "250%";
      adjust-underline-thickness = "25%";

      command = "fish";
      mouse-hide-while-typing = true;
    };
  };
}
