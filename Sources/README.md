# NaverWeather API Client

네이버 날씨 API를 위한 Swift 클라이언트 라이브러리입니다.

## 📁 파일 구조

```
NaverWeather/
├── NaverWeather.swift           # 진입점 및 문서
├── NaverWeatherModels.swift     # 모든 데이터 모델
├── NaverWeatherEndpoint.swift   # API 엔드포인트 정의
├── NaverWeatherError.swift      # 에러 타입
└── NaverWeatherAPIClient.swift  # API 클라이언트 구현
```

## 🚀 기능

### 1. 지역 자동완성 (Autocomplete)
빠른 자동완성 검색 기능

```swift
let client = NaverWeatherAPIClient.shared
let locations = try await client.searchLocations(query: "성남")

for location in locations {
    print("\(location.name) - \(location.fullName)")
}
```

### 2. 지역 검색 (Search Region)
좌표 정보를 포함한 상세 지역 검색

```swift
let regions = try await client.searchRegion(keyword: "성남")

for region in regions {
    print("\(region.name) - \(region.fullName)")
    if let lat = region.latitude, let lon = region.longitude {
        print("위치: \(lat), \(lon)")
    }
}
```

### 3. 국가 날씨 예보 (Nation Forecast)
전국 날씨 예보 정보 조회

```swift
let dateFormatter = DateFormatter()
dateFormatter.dateFormat = "yyyyMMdd"
let today = dateFormatter.string(from: Date())

let forecasts = try await client.getNationForecast(date: today, timeType: "am")

for forecast in forecasts {
    print("\(forecast.regionName): \(forecast.temperature ?? "")°")
    print("날씨: \(forecast.weatherDescription ?? "")")
    print("강수량: \(forecast.rainfall ?? "")")
}
```

## 📦 모델

### Location
자동완성 결과

```swift
struct Location: Identifiable {
    let id: String
    let name: String
    let fullName: String
    let type: String
}
```

### RegionResult
지역 검색 결과 (좌표 포함)

```swift
struct RegionResult: Identifiable {
    let id: String
    let name: String
    let fullName: String
    let type: String
    let latitude: Double?
    let longitude: Double?
}
```

### ForecastItem
날씨 예보 정보

```swift
struct ForecastItem: Identifiable {
    let regionId: String
    let regionName: String
    let temperature: String?
    let weatherIcon: String?
    let weatherDescription: String?
    let rainfall: String?
}
```

## ⚠️ 에러 처리

```swift
do {
    let locations = try await client.searchLocations(query: "서울")
} catch NaverWeatherError.invalidURL {
    print("잘못된 URL입니다.")
} catch NaverWeatherError.networkError(let error) {
    print("네트워크 오류: \(error)")
} catch NaverWeatherError.decodingError(let error) {
    print("데이터 파싱 실패: \(error)")
} catch NaverWeatherError.httpError(let statusCode) {
    print("HTTP 오류: \(statusCode)")
} catch {
    print("알 수 없는 오류: \(error)")
}
```

## 🧪 테스트

테스트 파일: `NaverWeatherTests.swift`

```bash
# 모든 테스트 실행
swift test

# Xcode에서 테스트
Cmd + U
```

## 🔧 API 엔드포인트

| API | 엔드포인트 | 설명 |
|-----|-----------|------|
| Autocomplete | `GET /ac` | 지역 자동완성 |
| Search Region | `GET /search/api/searchRegion` | 지역 검색 |
| Nation Forecast | `GET /choiceApi/api` | 국가 날씨 예보 |

## 📝 요구사항

- Swift 5.5+
- iOS 15.0+ / macOS 12.0+
- Swift Concurrency (async/await)

## 🎯 특징

- ✅ Swift Concurrency 지원
- ✅ Actor 기반 thread-safe 설계
- ✅ 제네릭 기반 재사용 가능한 API
- ✅ 타입별로 깔끔하게 분리된 파일 구조
- ✅ 포괄적인 에러 처리
- ✅ 완전한 테스트 커버리지

## 📄 라이센스

이 프로젝트는 개인 프로젝트입니다.
