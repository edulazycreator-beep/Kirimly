# Data safety form — suggested answers

| Question | Answer | Why |
|---|---|---|
| Does the app collect or share user data? | **No** | Nothing is sent to the developer or third parties. Transfers go device-to-device on the local network. |
| Is all user data encrypted in transit? | **No** (answer "No" to be safe) | Android ↔ Android is E2E encrypted; browser (Safari) transfers use local HTTP. |
| Can users request deletion? | Not applicable (no data collected) | History and settings can be cleared in the app; uninstalling removes everything. |
| Files & docs, Photos & videos | Not collected | Processed on device and sent only to the user's own devices ("on-device, ephemeral" is not collection). |
| Device or other IDs | Not collected | The random device ID stays on the device / local network. |
| App activity, crash logs | Not collected | Stored locally; shared only if the user chooses "Share log". |
| Purchase history | Not collected by the app | Purchases go through Google Play Billing; Google handles payment data. Check Google's current guidance for the Billing and In-App Review libraries when submitting. |
