//
//  NaverWeatherEndpoint.swift
//  NaverWeather
//
//  Created by Peter on 12/11/25.
//

import Foundation

/// 네이버 날씨 API 엔드포인트
enum NaverWeatherEndpoint {
    /// 지역 검색(자동완성용)
    case autocomplete(query: String)
    /// 지역 검색
    case searchRegion(keyword: String)
    /// 전국 날씨
    case nationForecast(date: String, timeType: String)
    // 추후 추가될 엔드포인트들
    // case currentWeather(locationId: String)
    // case forecast(locationId: String)
    
    var baseURL: String {
        switch self {
        case .autocomplete:
            return "https://ac.weather.naver.com"
        case .searchRegion, .nationForecast:
            return "https://weather.naver.com"
        // case .currentWeather, .forecast:
        //     return "https://weather.naver.com"
        }
    }
    
    var path: String {
        switch self {
        case .autocomplete:
            return "/ac"
        case .searchRegion:
            return "/search/api/searchRegion"
        case .nationForecast:
            return "/choiceApi/api"
        }
    }
    
    var queryItems: [URLQueryItem] {
        switch self {
        case .autocomplete(let query):
            return [
                URLQueryItem(name: "q_enc", value: "utf-8"),
                URLQueryItem(name: "r_format", value: "json"),
                URLQueryItem(name: "r_enc", value: "utf-8"),
                URLQueryItem(name: "r_lt", value: "1"),
                URLQueryItem(name: "st", value: "1"),
                URLQueryItem(name: "q", value: query)
            ]
        case .searchRegion(let keyword):
            return [
                URLQueryItem(name: "keyword", value: keyword)
            ]
        case .nationForecast(let date, let timeType):
            // JSON 쿼리 생성
            let query = NationForecastQuery(
                nationFcast: .init(aplYmd: date, hdayType: timeType)
            )
            
            if let jsonData = try? JSONEncoder().encode(query),
               let jsonString = String(data: jsonData, encoding: .utf8) {
                return [
                    URLQueryItem(name: "choiceQuery", value: jsonString)
                ]
            }
            return []
        }
    }
    
    var httpMethod: String {
        switch self {
        case .autocomplete, .searchRegion, .nationForecast:
            return "GET"
        }
    }
}
