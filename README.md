# medstoreai

A new Flutter project.

## Backend Connection

This app now supports backend data loading for medicines and doctors.

- Default backend URL: `http://10.0.2.2:3000`
- Override with dart define:

```bash
flutter run --dart-define=API_BASE_URL=http://<YOUR_HOST>:<PORT>
```

Expected endpoints:

- `GET /api/medicines`
- `GET /api/doctors`

Accepted response shapes:

- JSON array directly, or
- Object with list in `data`, `items`, `medicines` / `doctors`

If backend is unavailable, the app falls back to demo data.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
