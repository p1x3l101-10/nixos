{ functions
, homeDirectory
}:

{
  AIControls = functions.AIControls.process {
    Default = false;
    Translations = true;
  };
  AutofillAddressEnabled = false;
  AutofillCreditCardEnabled = false;
  DefaultDownloadDirectory = "${homeDirectory}/Downloads";
  DisableAccounts = true;
  DisableAppUpdate = true;
  DisableFeedbackCommands = true;
  DisableFirefoxStudies = true;
  DisablePocket = true;
  DisableTelemetry = true;
  DontCheckDefaultBrowser = true;
  OfferToSaveLogins = false;
}
