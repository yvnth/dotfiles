{ ... }:
{
  flake.nixosModules.spicetify =
    {
      inputs,
      pkgs,
      lib,
      ...
    }:
    let
      spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      imports = [ inputs.spicetify-nix.nixosModules.spicetify ];

      config.programs.spicetify.enable = true;
      config.programs.spicetify.theme = lib.mkForce spicePkgs.themes.catppuccin;
      config.programs.spicetify.colorScheme = lib.mkForce "frappe";
      config.programs.spicetify.enabledCustomApps = [
        spicePkgs.apps.marketplace
      ];
      config.programs.spicetify.enabledExtensions = with spicePkgs.extensions; [
        adblockify
        autoSkipVideo
        fullAlbumDate
        loopyLoop
        simpleBeautifulLyrics
        songStats
        trashbin
        volumePercentage
        wikify
      ];
      config.programs.spicetify.enabledSnippets = with spicePkgs.snippets; [
        amogusDancing
        disableRecommendations
        fixDjIcon
        fixedEpisodesIcon
        fixLikedButton
        fixLikedIcon
        fixListenTogetherButton
        fixPlaylistHover
        fixProgressBar
        hideAudiobooksButton
        hidePodcastButton
        jumpingZerotwo
        pointer
        removeDuplicatedFullscreenButton
        removePopular
        removeRecentlyPlayed
        removeTheArtistsAndCreditsSectionsFromTheSidebar
        rightCoverArt
        rotatingCoverart
        roundedButtons
        thickerBars
      ];
    };
}
