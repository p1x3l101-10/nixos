{
  svg.context-properties.content.enabled = true;
  layers.acceleration.force-enabled = true;
  gfx.webrender = {
    all = true;
    enabled = true;
  };
  layout.css.backdrop-filter.enabled = true;
  browser = {
    contextual-password-manager.enabled = false;
    search.suggest.enabled = true;
    startup.page = 0;
    discovery.enabled = false;
    contentblocking.category = "strict";
    bookmarks.addedImportButton = false;
    toolbars.bookmarks.visibility = "always";
    translations.enable = true;
    tabs.allow_transparent_browser = true;
  };
  services = {
    passwordSavingEnabled = false;
  };
  widget = {
    dmabuf.force-enabled = true;
    use-xdg-desktop-portal.file-picker = 1;
  };
  gemera.smoothScroll = true;
  app = {
    normandy.first_run = false;
    update.auto = false;
    shield.optoutstudies = false;
  };
  sidebar.verticalTabs = true;
  extensions = {
    autoDisableScopes = 0;
    getAddons.showPane = false;
    htmlaboutaddons.recommendations.enabled = false;
    webextensions.ExtensionStorageIDB.enabled = false;
    update.enabled = false;
  };
  cookiebanners = {
    bannerClicking.enabled = true;
    service = {
      "mode.privateBrowsing" = 1;
      mode = 1;
    };
  };
  privacy = {
    trackingprotection = {
      enabled = true;
      pbmode.enabled = true;
      emailtracking.enabled = true;
      socialtracking.enabled = true;
      cryptomining.enabled = true;
      fingerprinting.enabled = true;
      fingerprintingProtection = true;
      resistFingerprinting = true;
      "resistFingerprinting.pbmode" = true;
      query_stripping = {
        enabled = true;
        "enabled.pbmode" = true;
      };
    };
    clearOnShutdown_v2 = {
      cookiesAndStorage = true;
      cache = true;
    };
  };
  network = {
    auth.subresource-http-auth-allow = 1;
    protocol-handler.expose-all = true;
  };
  fission.autostart = true;
  identity.fxaccounts = {
    enabled = false;
    pairing.enabled = false;
    toolbar = {
      enabled = false;
      appMenuSignInPromo.dismissed = true;
    };
  };
  toolkit.legacyUserProfileCustomizations.stylesheets = true;
}
