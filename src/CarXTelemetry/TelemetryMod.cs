using KSL.API;

namespace CarXTelemetry {
	[KSLMeta("CarXTelemetry", "0.1.0", "vintio")]
	public sealed class TelemetryMod : BaseMod {
		private bool isRunning;

		private void Start() {
			isRunning = true;
			Kino.Log.Info("CarXTelemetry 0.1.0 started.");
		}

		private void OnDestroy() {
			isRunning = false;
			Kino.Log.Info("CarXTelemetry stopped.");
		}

		public override void OnUIDraw() {
			Kino.UI.Label(isRunning
				? "Telemetry mod is running."
				: "Telemetry mod is stopped.");
		}
	}
}
