# Permission declarations (Play Console)

| Permission | Used for | Notes for review |
|---|---|---|
| `INTERNET`, `ACCESS_NETWORK_STATE`, `ACCESS_WIFI_STATE`, `CHANGE_WIFI_STATE`, `CHANGE_WIFI_MULTICAST_STATE` | Local HTTP server on the Wi-Fi network, mDNS discovery (`_kirimly._tcp`, `kirimly.local`), Google Play Billing | Transfers stay on the local network. |
| `FOREGROUND_SERVICE` + `FOREGROUND_SERVICE_DATA_SYNC` | Keeps the transfer server alive while files move | Declare **Data sync**: user-initiated file transfers between the user's own devices; stops automatically when idle. Video: open the app, start receiving, send a file from another phone, show the notification and progress. |
| `POST_NOTIFICATIONS` | Server status, Accept/Decline for incoming transfers | |
| `WAKE_LOCK` | Wi-Fi lock during transfers | |
| `WRITE_EXTERNAL_STORAGE` (max SDK 28) | Save to Downloads on Android 8–9 | |
| `com.android.vending.BILLING` (from the Billing library) | Kirimly Pro one-time purchase | |

No location, Bluetooth, contacts, camera, microphone or "all files" access.
