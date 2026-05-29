# Example Codex prompts

```text
Use $android-reverse-engineering to decompile ./release.apk with --deobf, summarize the manifest, identify the launcher Activity, and write api-report.md.
```

```text
Use $android-reverse-engineering to inspect ./release-decompiled/sources and extract Retrofit, OkHttp, Volley, hardcoded URLs, auth headers, and base URLs.
```

```text
Use $android-reverse-engineering to trace how the login button sends a network request. Start from LoginActivity and map Activity → ViewModel/Presenter → Repository → API Service.
```

```text
Use $android-reverse-engineering to compare jadx and Fernflower output for ./library.aar and tell me which classes should be read from each engine.
```
