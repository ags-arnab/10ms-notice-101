# AI usage log

Prompts given to the AI coding assistant while building this project, in order.

## 1

I have initialized the flutter app here. From now on create my folder structure the way this command does it, one feature folder with data, domain and presentation inside, and the shared things in core.

```bash
mkdir -p lib/core/{utils,theme,router,network,storage,debug,error,widgets}
mkdir -p lib/features/notices/data/{dto,mock,sources,repositories}
mkdir -p lib/features/notices/domain/{entities,repositories}
mkdir -p lib/features/notices/presentation/{providers,screens,widgets}
mkdir -p assets/mock assets/translations docs/screenshots test/helpers
```

Keep this command in memory, any new feature will follow the same structure. Also no destructive commands, if something has to be deleted ask me first.

Now set up the project. Set the package name correctly too. Add riverpod with the generator, go_router, dio, freezed, json_serializable, easy_localization, shared_preferences, connectivity_plus and intl. Make the lint rules strict in analysis_options.yaml, and add a build.yaml so the json fields are snake case. Register the mock and translations folders as assets and add the generated files to gitignore.

Then set the app icon, there is a PNG icon placed in the folder, Logo_10_minute_school.png. There is also an SVG WebP logo, 10_Minute_School_Logo.svg.webp, use that one for the splash screen. Use flutter_launcher_icons and flutter_native_splash for these. When everything is done run format and analyze, then run the app so I can check the icon and splash.
