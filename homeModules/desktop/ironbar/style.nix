{ config, ... }:

let
  colors = config.lib.stylix.colors.withHashtag;
  fonts = config.stylix.fonts;
in
{
  programs.ironbar = {
    style = /* css */ ''
      @define-color background ${colors.base00};
      @define-color accent ${colors.base0D};
      @define-color text ${colors.base05};
      @define-color alt ${colors.base07};
      @define-color urgent ${colors.base08};

      * {
          font-family: "${fonts.monospace.name}";
          font-size: ${toString fonts.sizes.desktop}px;
          padding: 0;
          border-radius: 0;
      }

      #bar {
          background-color: @background;
      }

      #bar #end, .clock, .volume, .brightness, .battery {
          font-weight: bold;

          background: @accent;
          color: @background;
          
          padding-right: 1ex;
          border: none;
      }

      #bar #end .widget {
          margin-left: 1ex;
      }

      .focused {
          padding-left: 1ex;
          color: @text;
      }

      .workspaces .item {
          background: @text;
          color: @background;
          border: 0;
          
          padding-left: 1ex;
          padding-right: 1ex;
      }

      .workspaces .item:hover {
          background: @alt;
          color: @background;
      }

      .workspaces .item.inactive {
          color: @text;
          background: transparent;
      }

      .workspaces .item.focused {
          font-weight: bold;
          color: @alt;
          background: @accent;
      }

      .workspaces .item.urgent {
          background: @urgent;
      }

      .bindmode {
          background: @accent;
          color: @alt;
          
          padding-left: 1ex;
          padding-right: 1ex;
          
          font-weight: bold;
          text-transform: uppercase;
      }
    '';
  };
}
