# Day 32 Changes (`apps/02-news-reader`)

- Added `apps/02-news-reader/pubspec.yaml`, `analysis_options.yaml`, `.env.example`
- Added `apps/02-news-reader/assets/sample_news.json`
- Added `apps/02-news-reader/lib/models/article.dart` (`Source`, `Article`)
- Added `apps/02-news-reader/lib/repositories/news_repository.dart` (`NewsRepository`, `HttpNewsRepository`, `NewsResult`, `NewsException`)
- Added `apps/02-news-reader/lib/screens/headlines_screen.dart` (`HeadlinesScreen` with loading/empty/error+retry/data + sample-data banner)
- Added `apps/02-news-reader/lib/main.dart` and initial `test/news_reader_test.dart`
