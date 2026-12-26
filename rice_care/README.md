# rice_care

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Supabase configuration

The app requires the Supabase URL and a client API key at build time. In the
Supabase Dashboard, copy the Project URL and the project's **Publishable key**
(or its legacy **anon** key). Do not use a `service_role` or secret key in the
mobile app. Configure both values from the same Supabase project:

```powershell
flutter run `
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT_REF.supabase.co `
  --dart-define=SUPABASE_PUBLISHABLE_KEY=YOUR_PUBLISHABLE_OR_LEGACY_ANON_KEY
```

Replace both example values before running. The app will stop with a
configuration error if either value is missing; the values are not stored in
source code. Pass the same defines to `flutter build apk` when producing an APK.

## Google Sign-In setup for Android

`AuthService` uses the Google OAuth **Web application client ID** as
`serverClientId` to obtain an ID token. This is separate from the Supabase API
key. Keep that ID set to the Web client ID from the intended Google Cloud
project. In the same Google Cloud project, configure an Android OAuth client
for this app's application ID (`com.example.rice_care`) and the SHA-1
fingerprint of the signing certificate used to install the app (include debug
and release fingerprints as needed). No `google-services.json` is used by this
Google Sign-In flow.

Also enable Google under Supabase Dashboard > Authentication > Sign In /
Providers, and configure the provider with the matching Google Web client
credentials. Supabase is initialized in `main()` before the login screen and
authentication service are created.

## Rice disease prediction and history

The bundled `assets/models/rice_disease_model_fixed.tflite` model is loaded
locally with `flutter_litert`. Its verified input is `[1, 224, 224, 3]`
float32 and its output is `[1, 4]` float32 with a Softmax output. Image
preprocessing uses RGB, direct bilinear resize to 224x224, and
`(pixel / 127.5) - 1`. Class order is Dead Heart, Healthy Rice, Neck Blast,
White Head.

After prediction, the original selected image is uploaded to the private
`rice-disease-images` bucket, then saved in `public.prediction_history`. Apply
`supabase/migrations/20261226195000_prediction_history_and_image_storage.sql`
to the same Supabase project as the app. It keeps the bucket private and adds
owner-only RLS policies for prediction rows and bucket objects. Never add a
service-role key to the app.

On an Android device, provide the Supabase URL and publishable (or legacy anon)
key as described above. Sign in, capture an image or choose one from the
gallery, and tap **Predict Disease**. If uploading or saving fails, use the
retry action on the result screen. Open **Prediction History** to load older
predictions and view their images through short-lived signed URLs.
