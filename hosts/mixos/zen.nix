{inputs, ...}: let
  mkExtensionSettings = builtins.mapAttrs (_: install_url: {
    inherit install_url;
    installation_mode = "force_installed";
  });
in {
  environment.etc = {
    "1password/custom_allowed_browsers" = {
      text = ''
        .zen-wrapped
      '';
      mode = "0755";
    };
  };

  environment.systemPackages = [
    (inputs.zen-browser.packages.x86_64-linux.twilight.override {
      extraPolicies = {
        DisablePocket = true;
        DisableTelemetry = true;
        DisableAppUpdate = true;
        OfferToSaveLogins = false;
        NoDefaultBookmarks = true;
        DisableFirefoxStudies = true;
        DisableFeedbackCommands = true;
        DontCheckDefaultBrowser = true;
        PrivateBrowsingModeAvailability = 1;

        ExtensionSettings = mkExtensionSettings {
          # uBlock Origin
          "uBlock0@raymondhill.net" = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          # 1Password
          "{d634138d-c276-4fc8-924b-40a0ea21d284}" = "https://addons.mozilla.org/firefox/downloads/file/4951729/1password_x_password_manager-8.12.32.33.xpi";
          # Privacy Badger
          "jid1-MnnxcxisBPnSXQ@jetpack" = "https://addons.mozilla.org/firefox/downloads/latest/privacy-badger17/latest.xpi";
          # Unhook
          "myallychou@gmail.com" = "force_installed";
        };
      };
    })
  ];
}
