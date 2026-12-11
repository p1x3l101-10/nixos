{ ext, ... }:

{
  settings = {};
  packages = with ext.inputs.nur.legacyPackages.${ext.system}.repos.rycee.firefox-addons; [
    batchcamp
    pronoundb
    purpleadblock
    twitch-auto-points
    stylus
    ublock-origin
    sponsorblock
    return-youtube-dislikes
    ipfs-companion
    old-reddit-redirect
    reddit-enhancement-suite
    keepassxc-browser
    redirect-to-wiki-gg
    unpaywall
    #tampermonkey
    stylus
    steam-database
    indie-wiki-buddy
    darkreader
    startpage-private-search
    youtube-nonstop
    youtube-no-translation
    youtube-shorts-block
    varia-integrator
    ubo-scope
    tetrio-plus
    temporary-containers-plus
    nekocap
    modrinthify
    google-container
    facebook-container
    disconnect
    zen-internet
  ];
}
