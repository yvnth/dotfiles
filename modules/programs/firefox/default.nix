{ inputs, ... }:
let
  inherit (inputs.nixpkgs) lib;

  amo = slug: {
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
    installation_mode = "normal_installed";
  };

  extensions = {
    "{446900e4-71c2-419f-a6a7-df9c091e268b}" = amo "bitwarden-password-manager";
    "{bbb880ce-43c9-47ae-b746-c3e0096c5b76}" = amo "catppuccin-web-file-icons";
    "{5592f7cf-de74-494e-9a8a-9e4d7b5771ae}" = amo "catppuccin-frappe-pink";
    "clearcache@michel.de.almeida" = amo "clearcache";
    "{74145f27-f039-47ce-a470-a662b129930a}" = amo "clearurls";
    "copyplaintext@eros.man" = amo "copy-plaintext";
    "jid1-BoFifL9Vbdl2zQ@jetpack" = amo "decentraleyes";
    "jid1-KKzOGWgsW3Ao4Q@jetpack" = amo "i-dont-care-about-cookies";
    "{c84d89d9-a826-4015-957b-affebd9eb603}" = amo "mal-sync";
    "new-window-without-toolbar@tkrkt.com" = amo "new-window-without-toolbar";
    "{762f9885-5a13-4abd-9c77-433dcd38b8fd}" = amo "return-youtube-dislikes";
    "{2e5ff8c8-32fe-46d0-9fc8-6b8986621f3c}" = amo "search_by_image";
    "sponsorBlocker@ajay.app" = amo "sponsorblock";
    "{7a7a4a92-a2a0-41d1-9fd7-1e92480d612d}" = amo "styl-us";
    "uBlock0@raymondhill.net" = amo "ublock-origin";
    "myallychou@gmail.com" = amo "youtube-recommended-videos";
    "{d7742d87-e61d-4b78-b8a1-b469842139fa}" = amo "vimium-ff";
    "{7b1bf0b6-a1b9-42b0-b75d-252036438bdc}" = amo "youtube-high-definition";
  };

  betterfox =
    let
      lines = lib.splitString "\n" (builtins.readFile "${inputs.betterfox}/user.js");
      parse =
        l:
        let
          m = builtins.match "user_pref\\(\"([^\"]+)\", (.*)\\);.*" l;
        in
        lib.optional (m != null) {
          name = builtins.elemAt m 0;
          value = builtins.fromJSON (builtins.elemAt m 1);
        };
      parsed = lib.concatMap parse lines;
      expected = lib.count (l: lib.hasPrefix "user_pref(" l) lines;
    in
    assert lib.assertMsg (
      builtins.length parsed == expected
    ) "Betterfox: parsed ${toString (builtins.length parsed)} of ${toString expected} prefs";
    lib.listToAttrs parsed;

  ui = {
    "browser.startup.page" = 3;
    "browser.startup.homepage" = "about:blank";
    "browser.newtabpage.enabled" = false;
    "browser.toolbars.bookmarks.visibility" = "never";
    "browser.toolbars.bookmarks.showOtherBookmarks" = false;
    "browser.urlbar.suggest.engines" = false;
    "browser.urlbar.suggest.history" = false;
    "browser.urlbar.suggest.openpage" = false;
    "browser.urlbar.suggest.searches" = false;
    "browser.urlbar.suggest.topsites" = false;
    "browser.download.useDownloadDir" = false;
    "sidebar.verticalTabs" = true;
    "sidebar.visibility" = "expand-on-hover";
    "general.autoScroll" = true;
    "accessibility.typeaheadfind" = true;
    "media.videocontrols.picture-in-picture.video-toggle.enabled" = false;
    "privacy.fingerprintingProtection" = true;
    "privacy.query_stripping.enabled" = true;
    "privacy.query_stripping.enabled.pbmode" = true;
    "privacy.trackingprotection.enabled" = true;
    "privacy.trackingprotection.socialtracking.enabled" = true;
    "extensions.activeThemeID" = "{5592f7cf-de74-494e-9a8a-9e4d7b5771ae}";
    "intl.accept_languages" = "en-us";
  };

  bookmarks = map (b: b // { Placement = "toolbar"; }) [
    {
      Title = "yt";
      URL = "https://www.youtube.com/";
    }
    {
      Title = "gmail";
      URL = "https://mail.google.com/mail/u/0/#inbox";
    }
    {
      Title = "whatsapp";
      URL = "https://web.whatsapp.com/";
    }
    {
      Title = "github";
      URL = "https://github.com/yvnth";
    }
    {
      Title = "linkedin";
      URL = "https://www.linkedin.com/in/yvnth/";
    }
    {
      Title = "claude";
      URL = "https://claude.ai/new";
    }
    {
      Title = "chatgpt";
      URL = "https://chatgpt.com/";
    }
    {
      Title = "anilist";
      URL = "https://anilist.co/user/yvnth/";
    }
    {
      Title = "mangafire";
      URL = "https://mangafire.to/";
    }
    {
      Title = "nix";
      URL = "https://search.nixos.org/packages?channel=unstable";
    }
    {
      Title = "homepage";
      URL = "https://home.yvnth.dev/";
    }
  ];

  userChrome = ''
    :root {
      --border-radius-small: 0 !important;
      --border-radius-medium: 0 !important;
      --border-radius-large: 0 !important;
      --tab-border-radius: 0 !important;
      --toolbarbutton-border-radius: 0 !important;
      --toolbarbutton-inner-padding: 6px !important;
      --urlbar-border-radius: 0 !important;
      --arrowpanel-border-radius: 0 !important;
      --panel-border-radius: 0 !important;
    }

    #urlbar-background,
    #urlbar,
    #searchbar,
    .urlbarView-row,
    .tab-background,
    .tab-content,
    .toolbarbutton-1,
    .toolbarbutton-icon,
    #sidebar-main,
    #tabbrowser-tabpanels,
    .browserContainer,
    panel,
    menupopup {
      border-radius: 0 !important;
    }
  '';

  line =
    fn: name: value:
    "${fn}(${builtins.toJSON name}, ${builtins.toJSON value});";
in
{
  flake.nixosModules.firefox =
    { lib, pkgs, ... }:
    {
      programs.firefox.enable = true;
      programs.firefox.package = pkgs.firefox-devedition;

      programs.firefox.autoConfig = lib.concatStringsSep "\n" (
        lib.mapAttrsToList (line "pref") betterfox ++ lib.mapAttrsToList (line "defaultPref") ui
      );

      programs.firefox.policies.DisableAccounts = true;
      programs.firefox.policies.DisableFirefoxAccounts = true;
      programs.firefox.policies.DisableTelemetry = true;
      programs.firefox.policies.DisableFirefoxStudies = true;
      programs.firefox.policies.DontCheckDefaultBrowser = true;
      programs.firefox.policies.OfferToSaveLogins = false;
      programs.firefox.policies.PasswordManagerEnabled = false;
      programs.firefox.policies.NoDefaultBookmarks = true;
      programs.firefox.policies.Bookmarks = bookmarks;
      programs.firefox.policies.ExtensionSettings = extensions;

      system.activationScripts.firefoxUserChrome = ''
        for p in /home/yvnth/.config/mozilla/firefox/*.dev-edition-default; do
          [ -d "$p" ] || continue
          mkdir -p "$p/chrome"
          ln -sf ${pkgs.writeText "userChrome.css" userChrome} "$p/chrome/userChrome.css"
          chown -h yvnth:users "$p/chrome" "$p/chrome/userChrome.css"
        done
      '';
    };
}
