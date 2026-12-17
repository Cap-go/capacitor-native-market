# Capacitor Native Market Plugin: Open App Store and Google Play Pages

<a id="capacitor-native-market-plugin"></a>

Send users to your app's store page from your Capacitor app, to rate it, update it or discover your other apps on the App Store and Google Play.

`@capgo/capacitor-native-market` is a Capacitor plugin for iOS and Android, usable in Ionic and plain Capacitor apps. Store listings and store search work on both platforms, and on iOS the plugin looks up your App Store ID from the bundle ID you pass as `appId`. On Android, `appId` is the package name, so pass the platform-specific value when your iOS bundle ID and Android package name differ. Developer pages, collections and Editor's choice pages are Android only. Not available on web.

<a href="https://capgo.app/?ref=plugin_native_market"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-native-market" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_native_market">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_native_market) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-native-market` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-native-market to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_native_market) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_native_market)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-native-market/main/assets/github-social-preview.png" alt="@capgo/capacitor-native-market for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Store listing**: `openStoreListing()` opens an app's page on the App Store or Google Play.
- **Search**: `search()` opens a store search for your terms.
- **Developer page**: `openDevPage()` on Google Play.
- **Collections**: `openCollection()` and `openEditorChoicePage()` on Google Play.
- **Platforms**: iOS and Android. Developer pages, collections and Editor's choice are Android only. Not available on web.

## Why Native Market?

Deep-link your users directly to your app's store listing, developer page, or search results. Essential for:

- **Prompting app reviews** - Direct users to leave ratings and reviews
- **Update notifications** - Send users to download the latest version
- **Cross-promotion** - Link to your other apps or developer page
- **Search visibility** - Open store searches for specific terms

Simple, focused plugin that handles all the platform-specific store linking logic for you.

## Maintainers

| Maintainer      | GitHub                              | Social                                                | Sponsoring Company |
| --------------- | ----------------------------------- | ----------------------------------------------------- | ------------------ |
| Martin Donadieu | [riderx](https://github.com/riderx) | [@martindonadieu](https://twitter.com/martindonadieu) |                    |

Maintenance Status: Actively Maintained

## Documentation

Read the full [Capacitor Native Market plugin documentation](https://capgo.app/docs/plugins/native-market/) on the Capgo docs, or start with the [Capacitor Native Market getting started guide](https://capgo.app/docs/plugins/native-market/getting-started/).

<a id="compatibility"></a>

## Capacitor version compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

Upgrading an existing app from v8? Read [Migrating from v8 to v9](#migrating-from-v8-to-v9) before you run the install command, because v9 needs Capacitor 9 installed in the same step.

<a id="installation"></a>

## Install the Capacitor Native Market plugin

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-native-market` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

To use npm

```bash
npm install @capgo/capacitor-native-market
```

To use yarn

```bash
yarn add @capgo/capacitor-native-market
```

Sync native files

```bash
npx cap sync
```

iOS Platform: No further action required.

Android Platform: No further action required.

## Configuration

No configuration required for this plugin

<a id="supported-methods"></a>

## Supported methods on iOS and Android

| Name                 | Android | iOS | Web |
| :------------------- | :------ | :-- | :-- |
| openStoreListing     | ✅      | ✅  | ❌  |
| openDevPage          | ✅      | ❌  | ❌  |
| openCollection       | ✅      | ❌  | ❌  |
| openEditorChoicePage | ✅      | ❌  | ❌  |
| search               | ✅      | ✅  | ❌  |

<a id="usage"></a>

## Usage: open the App Store or Google Play from your app

```typescript
import { NativeMarket } from '@capgo/capacitor-native-market';

/**
 * This method will launch link in Play/App Store.
 * @param appId - ID of your application. Eg. com.example.app
 * @param [country] - International country code if application is not published in the US App store (only for iOS). Eg. IT
 * @returns void
 */
NativeMarket.openStoreListing({
  appId: 'com.example.app',
  country: 'IT',
});

/**
 * This method will deep-link directly to an Play/App store listing page.
 * @param devId - ID of developer. Eg. com.example.app
 * @returns void
 */
NativeMarket.openDevPage({
  devId: '5700313618786177705',
});

/**
 * This method will link users to a collection or top charts.
 * @param name - name of the collection. Click [here](https://developer.android.com/distribute/marketing-tools/linking-to-google-play#OpeningCollection) for android options.
 * @returns void
 */
NativeMarket.openCollection({
  name: 'featured',
});

/**
 * This method will link users to Editor's choice page.
 * @param editorChoice - ID of your application. Eg. editorial_fitness_apps_us
 * @returns void
 */
NativeMarket.openEditorChoicePage({
  editorChoice: 'editorial_fitness_apps_us',
});

/**
 * This method will link users to custom search query.
 * @param editorChoice - terms to be searched in Play/App store.
 * @returns void
 */
NativeMarket.search({
  terms: 'capacitor',
});
```

## Migrating from v8 to v9

v9 of `@capgo/capacitor-native-market` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-native-market@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Need more features? Full-suite Capgo plugins

This plugin is a focused, lightweight package. If you need a broader native feature set in one plugin:

- [`@capgo/capacitor-app-update`](https://github.com/Cap-go/capacitor-app-update) ([docs](https://capgo.app/docs/plugins/app-update/)) — Need more than Opening Google Play Store and Apple App Store app listings (`openAppStore` in `app-update` vs `openStoreListing` + `openDevPage`/`openCollection`/`search` in `native-market`)? `@capgo/capacitor-app-update` includes this plus Google Play In-App Update SDK (immediate & flexible update flows with install progress) and App Store version-availability checks (`getAppUpdateInfo`).

### Complementary Capgo plugins

- [`@capgo/capacitor-in-app-review`](https://github.com/Cap-go/capacitor-in-app-review) ([docs](https://capgo.app/docs/plugins/in-app-review/)) — Use `capacitor-in-app-review` to prompt for ratings natively inside the app, or `capacitor-native-market` to deep-link users directly to your store listing/developer page.
- [`@capgo/capacitor-android-inline-install`](https://github.com/Cap-go/capacitor-android-inline-install) ([docs](https://capgo.app/docs/plugins/android-inline-install/)) — Use `capacitor-android-inline-install` for in-app Play Store install overlays (eligible apps) or `capacitor-native-market` to open external Play Store / App Store pages.
<!-- capgo-related-plugins:end -->

<a id="api"></a>

## Capacitor Native Market plugin API

<docgen-index>

* [`openStoreListing(...)`](#openstorelisting)
* [`openDevPage(...)`](#opendevpage)
* [`openCollection(...)`](#opencollection)
* [`openEditorChoicePage(...)`](#openeditorchoicepage)
* [`search(...)`](#search)
* [`getPluginVersion()`](#getpluginversion)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor Native Market Plugin for opening app store listings and pages.

### openStoreListing(...)

```typescript
openStoreListing(options: { appId: string; country?: string; }) => Promise<void>
```

Launch app listing page in Play Store (Android) or App Store (iOS).

| Param         | Type                                              | Description                                   |
| ------------- | ------------------------------------------------- | --------------------------------------------- |
| **`options`** | <code>{ appId: string; country?: string; }</code> | - Configuration for opening the store listing |

**Since:** 1.0.0

--------------------


### openDevPage(...)

```typescript
openDevPage(options: { devId: string; }) => Promise<void>
```

Deep-link directly to a developer's page in the Play Store.
Android only.

| Param         | Type                            | Description                       |
| ------------- | ------------------------------- | --------------------------------- |
| **`options`** | <code>{ devId: string; }</code> | - Configuration with developer ID |

**Since:** 1.0.0

--------------------


### openCollection(...)

```typescript
openCollection(options: { name: string; }) => Promise<void>
```

Link users to a collection or top charts in the Play Store.
Android only.

| Param         | Type                           | Description                          |
| ------------- | ------------------------------ | ------------------------------------ |
| **`options`** | <code>{ name: string; }</code> | - Configuration with collection name |

**Since:** 1.0.0

--------------------


### openEditorChoicePage(...)

```typescript
openEditorChoicePage(options: { editorChoice: string; }) => Promise<void>
```

Link users to Editor's choice page in the Play Store.
Android only.

| Param         | Type                                   | Description                           |
| ------------- | -------------------------------------- | ------------------------------------- |
| **`options`** | <code>{ editorChoice: string; }</code> | - Configuration with editor choice ID |

**Since:** 1.0.0

--------------------


### search(...)

```typescript
search(options: { terms: string; }) => Promise<void>
```

Search the Play Store (Android) or App Store (iOS) with custom search terms.

| Param         | Type                            | Description                       |
| ------------- | ------------------------------- | --------------------------------- |
| **`options`** | <code>{ terms: string; }</code> | - Configuration with search terms |

**Since:** 1.0.0

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 1.0.0

--------------------

</docgen-api>

## iOS Notes

If your app is not published in the US App Store, you might not be able to find it. In this case you must specify country code for lookup search to work.
