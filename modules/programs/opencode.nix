{ ... }:
let
  gopls = ../../dotfiles/.config/opencode/custom/gopls;
in
{
  programs.opencode = {
    enable = true;

    validateFiles = {
      config = true;
      cli = true;
    };

    settings = {
      shell = "/bin/bash";
      lsp = true;
      permission = {
        read."~/.go/pkg/mod/**" = "allow";
        external_directory."~/.go/pkg/mod/**" = "allow";
      };
      instructions = [ "${gopls}/instructions.md" ];
      mcp.servers.gopls = {
        type = "local";
        command = [ "${gopls}/mcp.sh" ];
      };
    };

    cli = {
      theme = {
        name = "tokyonight";
        mode = "dark";
      };
      diffs = {
        wrap = "word";
        tree = true;
        view = "auto";
      };
      session = {
        sidebar = "hide";
        scrollbar = true;
        thinking = "hide";
        image_preview = true;
      };
      animations = true;
      tabs = {
        layout = "vertical";
        enabled = false;
        mode = "off";
      };
      prompt = {
        image_preview = true;
        paste = "compact";
      };
    };
  };
}
