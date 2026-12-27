// Auto-disable "Auto ON" timer after the plug turns ON once.
// Makes Shelly's built-in "Auto ON" act as a true one-shot countdown timer.

Shelly.addEventHandler(function (event) {
  // Lyssna på när switchen (id 0) slås PÅ
  if (
    event.component === "switch:0" &&
    event.info &&
    event.info.state === true &&
    (event.info.event === "toggle" || event.info.source === "timer")
  ) {
    // Hämta nuvarande konfiguration för switch:0
    Shelly.call("Switch.GetConfig", { id: 0 }, function (cfg, error_code) {
      if (error_code !== 0 || !cfg) return;

      // Om Auto ON är aktiverad, stäng av den (sätt auto_on: false)
      if (cfg.auto_on === true) {
        print("Auto ON har triggat! Inaktiverar den så den inte loopar.");
        Shelly.call("Switch.SetConfig", {
          id: 0,
          config: { auto_on: false },
        });
      }
    });
  }
});

print("One-shot Auto ON timer-script är igång.");
