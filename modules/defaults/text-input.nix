{ ... }:

{
  system.defaults.NSGlobalDomain = {
    # Keep typed text unchanged by automatic substitutions and corrections.
    NSAutomaticCapitalizationEnabled = false;
    NSAutomaticDashSubstitutionEnabled = false;
    NSAutomaticInlinePredictionEnabled = false;
    NSAutomaticPeriodSubstitutionEnabled = false;
    NSAutomaticQuoteSubstitutionEnabled = false;
    NSAutomaticSpellingCorrectionEnabled = false;
  };

  system.defaults.CustomUserPreferences.NSGlobalDomain = {
    # Disable continuous spell checking separately from automatic correction.
    NSAllowContinuousSpellChecking = false;
  };
}
