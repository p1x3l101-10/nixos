{
  svg.context-properties.content.enabled = true;
  browser = {
    contextual-password-manager.enabled = false;
    search.suggest.enabled = true;
    startup.page = 0;
    firefox-view.feature-tour = builtins.toJSON {
      message = "FIREFOX_VIEW_FEATURE_TOUR";
      screen = "";
      complete = true;
    };
    uiCustomization = builtins.toJSON {
      placements = {
        widget-overflow-fixed-list = [];
        unified-extensions-area = [];
        nav-bar = [
          "sidebar-button"
          "back-button"
          "forward-button"
          "stop-reload-button"
          "customizableui-special-spring1"
          "vertical-spacer"
          "urlbar-container"
          "customizableui-special-spring2"
          "downloads-button"
          "unified-extensions-button"
          "reset-pbm-toolbar-button"
          "alltabs-button"
          "smartwindow-group-tabs-button"
          "ai-window-toggle"
        ];
        toolbar-menubar = [
          "menubar-items"
        ];
        TabsToolbar = [];
        vertical-tabs = [
          "tabbrowser-tabs"
        ];
        PersonalToolbar = [
          "personal-bookmarks"
        ];
      };
      seen = [
        "developer-button"
        "screenshot-button"
        "reset-pbm-toolbar-button"
        "smartwindow-group-tabs-button"
        "ai-window-toggle"
      ];
      dirtyAreaCache = [
        "nav-bar"
        "vertical-tabs"
        "toolbar-menubar"
        "TabsToolbar"
        "PersonalToolbar"
      ];
      currentVersion = 28;
      newElementCount = 3;
    };
    discovery.enabled = false;
    contentblocking.category = "strict";
    bookmarks.addedImportButton = false;
    toolbars.bookmarks.visibility = "always";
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
  zen = {
    welcome-screen.seen = true;
    little-window.enabled = false;
    view = {
      sidebar-expanded = false;
      "sidebar-expanded.max-width" = 10;
      use-single-toolbar = false;
      compact.enable-at-startup = false;
      grey-out-inactive-windows = false;
    };
    workspaces.seperate-essentials = false;
    widget.linux.transparency = true;
    experimental-no-window-controls = true;
    theme = {
      gradient.show-custom-colors = true;
      acrylic-elements = true;
    };
    # I dont like window sync, windows are new sessions damnit
    window-sync = {
      enabled = false;
      prefer-unsynced-windows = true;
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
  mod.sameerasw = {
    zen_trackpad_anim = true;
    zen_urlbar_zoom_anim = true;
  };
}
