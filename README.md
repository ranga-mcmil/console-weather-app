# SkyCast 🌤️

> 🐣 This is my first Swift project haha. Be gentle 😅

A command-line weather application written in Swift.

SkyCast fetches current weather conditions and a five-day forecast using the Open-Meteo API.

## ✨ Features

- Search weather by city name.
- Retrieve current weather conditions.
- Display temperature, humidity and wind speed.
- Display a five-day forecast.
- Convert WMO weather codes into readable conditions.
- Handle network and API errors.

## 🧰 Requirements

- Swift 6.0+
- macOS 13+
- Swift Package Manager

## 🚀 Getting Started

Clone the repository:

```bash
git clone https://github.com/ranga-mcmil/console-weather-app.git
cd console-weather-app
```

Build the application:

```bash
swift build
```

Run with the default location:

```bash
swift run skycast
```

Search for a specific city:

```bash
swift run skycast "Cape Town"
```

## 🧪 Testing (fingers crossed 🤞)

Run the test suite:

```bash
swift test
```

## 🛠️ Technologies

- Swift
- Swift Package Manager
- Foundation
- URLSession
- Codable
- Open-Meteo API

## 🌍 API

Weather data provided by:

https://open-meteo.com/

## 📜 License

MIT