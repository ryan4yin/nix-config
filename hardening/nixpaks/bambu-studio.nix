{
  lib,
  bambu-studio,
  mkNixPak,
  buildEnv,
  makeDesktopItem,
  runCommandLocal,
  nvidiaZink ? false,
  ...
}:
let
  appId = "com.bambulab.BambuStudio";
  package = bambu-studio;

  wrapped = mkNixPak {
    config = {
      imports = [ ./modules/slicer-policy.nix ];
      app = {
        inherit package;
        binPath = "bin/bambu-studio";
      };
      flatpak = { inherit appId; };
      # The Agora SDK used by the printer camera preview aborts when
      # PulseAudio initialization fails.
      slicer.enablePulse = true;
      bubblewrap.env = {
        # Work around wxWidgets HiDPI text clipping under fractional scaling.
        # https://github.com/bambulab/BambuStudio/issues/4959
        GDK_DPI_SCALE = "0.8";
      }
      # NVIDIA 620's OpenGL leaves the 3D viewport blank (WA-055); render through
      # Mesa Zink on the NVIDIA Vulkan driver instead.
      // lib.optionalAttrs nvidiaZink {
        __EGL_VENDOR_LIBRARY_FILENAMES = "/run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json";
        __GLX_VENDOR_LIBRARY_NAME = "mesa";
        MESA_LOADER_DRIVER_OVERRIDE = "zink";
        GALLIUM_DRIVER = "zink";
      };
    };
  };
  exe = lib.getExe wrapped.config.script;
  assets = runCommandLocal "bambu-studio-desktop-assets" { } ''
    mkdir -p $out/share
    ln -s ${package}/share/icons $out/share/icons
  '';
in
buildEnv {
  inherit (wrapped.config.script) name passthru;
  meta = wrapped.config.script.meta // {
    mainProgram = "bambu-studio";
  };
  paths = [
    wrapped.config.script
    assets
    (makeDesktopItem {
      name = "com.bambulab.BambuStudio";
      desktopName = "BambuStudio";
      genericName = "3D Printing Software";
      comment = "PC software for BambuLab 3D printers";
      exec = "${exe} %U";
      icon = "BambuStudio";
      terminal = false;
      startupWMClass = "bambu-studio";
      categories = [
        "Graphics"
        "3DGraphics"
        "Engineering"
      ];
      mimeTypes = [
        "model/stl"
        "model/3mf"
        "application/vnd.ms-3mfdocument"
        "application/prs.wavefront-obj"
        "application/x-amf"
        "x-scheme-handler/bambustudio"
        "model/step"
      ];
      extraConfig.X-Flatpak = appId;
    })
  ];
}
