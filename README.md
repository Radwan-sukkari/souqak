<p align="center">
  <img src="docs/logo.png" width="104" alt="Souqak logo">
</p>

<h1 align="center">Souqak · سوقك</h1>

<p align="center">
  An Arabic app for finding property, farms, cars and building materials in Syria.
</p>

<p align="center">
  <a href="https://play.google.com/store/apps/details?id=com.radwan.souq"><b>Google Play</b></a>
  &nbsp;·&nbsp;
  <a href="https://apps.apple.com/us/app/soukuq/id6748736300"><b>App Store</b></a>
</p>

<p align="center">
  <img src="docs/screens/car.webp" width="250" alt="A car for sale, with its photos in a honeycomb">
  &nbsp;
  <img src="docs/screens/homes.webp" width="250" alt="Homes for sale, each card with its own details">
  &nbsp;
  <img src="docs/screens/farm-filter.webp" width="250" alt="The filter while farms are chosen">
</p>

## What makes it special

- **One card fits everything.** A house, a farm and a car share one card and one page, and each shows its own details.
- **The filter follows the category.** Rooms and floor for a house, model and year for a car.
- **More than a list of ads.** Photos sit in a honeycomb and open large, with zoom and video.
- **It keeps trying.** When the connection is weak, requests are sent again and the app says what is happening.

## My part

I was the only Flutter developer, with a designer and a backend developer. The idea is the client's. I built the whole app for Android and iPhone in 2025.

## How it is built

- **A listing is modelled once.** The common part is shared, and each category adds its own details. Home, search, filters and the listing page all use it.
- **Requests are handled in the network layer.** It checks the connection, tries again and turns errors into values, so no page has to.
- **BLoC** with one generic state for loading, success and failure, and **go_router** for navigation.
- **Firebase** delivers push notifications.

```
lib/
  core/        networking, errors, routes, theme, dependency injection
  common/      shared widgets, loading placeholders, paging
  features/
    home_page/   ads, categories, urgent and discounted listings
    search/      search results
    filters/     one filter per category
    details/     one listing: photos, video, ways to get in touch
```

The code also holds a schools category. It was built, then taken out of the app at the owner's request.

## Run it

This copy leaves out the server address, the Firebase files and the signing key. With a server and a Firebase project of your own:

```bash
flutter pub get
flutterfire configure
flutter run --dart-define=API_BASE_URL=https://your-server.example/api/
```

Every push is analyzed and tested on Flutter 3.47.

---

<sub>The code is © Radwan Sukkari and is shown with the agreement of the app's owner, who owns the name, the logo and the pictures. See <a href="NOTICE.md">NOTICE.md</a>.</sub>
