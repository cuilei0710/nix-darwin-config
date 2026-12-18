{ ... }:

{
  system.defaults.NSGlobalDomain = {
    # Prevent automatic capitalization, substitutions, predictions, and corrections.
    NSAutomaticCapitalizationEnabled = false;
    NSAutomaticDashSubstitutionEnabled = false;
    NSAutomaticInlinePredictionEnabled = false;
    NSAutomaticPeriodSubstitutionEnabled = false;
    NSAutomaticQuoteSubstitutionEnabled = false;
    NSAutomaticSpellingCorrectionEnabled = false;
  };

  system.defaults.CustomUserPreferences.NSGlobalDomain = {
    # Disable spelling marks as you type in apps that honor this preference.
    NSAllowContinuousSpellChecking = false;
  };
}
