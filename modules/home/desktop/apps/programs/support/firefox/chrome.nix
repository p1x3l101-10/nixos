{ ... }:

{
  userChrome = ''
    /* Make elements transparent */
    #widget-overflow-mainView,
    #urlbar[open="true"] > #urlbar-background {
	    background: #00000088 !important;
	    backdrop-filter: contrast(100%) blur(10px) saturate(25%) !important;
	    border: none !important;
    }

    vbox#customization-panelWrapper box.panel-arrowcontent {
	    background: #0000 !important;
	    backdrop-filter: contrast(100%) blur(6px) !important;
	    border: none !important;
    }
  '';
  userContent = ''
    /* Disable loading page */
    @-moz-document url(about:blank) {
	    html:not(#ublock0-epicker), html:not(#ublock0-epicker) body, #newtab-customize-overlay {
        background: #00000088 !important;
	    }
    }
  '';
}
