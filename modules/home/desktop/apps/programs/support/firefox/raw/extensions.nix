{ extensionRepos
, mkConfExtension
}:

with extensionRepos.ryceeNur;

[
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
  (mkConfExtension keepassxc-browser {
    settings.settings = {
      autoReconnect = false;
      afterFillSorting = "sortByMatchingCredentials";
      afterFillSortingTotp = "sortByRelevantEntry";
      autoCompleteUsernames = true;
      autoFillAndSend = false;
      autoFillSingleEntry = false;
      autoFillRelevantCredential = false;
      autoFillSingleTotp = false;
      autoRetrieveCredentials = true;
      autoSubmit = false;
      bannerPosition = 1;
      checkUpdateKeePassXC = 0;
      clearCredentialsTimeout = 10;
      colorTheme = "system";
      connectionMethod = "nativemessaging";
      credentialSorting = "sortByGroupAndTitle";
      debugLogging = false;
      defaultGroup = "Logins";
      defaultPasskeyGroup = "Logins";
      defaultPasswordManager = false;
      defaultGroupAlwaysAsk = false;
      downloadFaviconAfterSave = true;
      passkeys = true;
      passkeysFallback = false;
      redirectAllowance = 3;
      saveDomainOnly = true;
      showGettingStartedGuideAlert = false;
      showGroupNameInAutocomplete = true;
      showLoginFormIcon = true;
      showLoginNotifications = true;
      showNotifications = true;
      showOTPIcon = true;
      showTroubleshootingGuideAlert = true;
      useCompactMode = false;
      useMonochromeToolbarIcon = false;
      useObserver = true;
      usePredefinedSites = true;
      usePasswordGeneratorIcons = false;
      sitePreferences = [];
    };
  })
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
]
