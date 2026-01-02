//
//  NaverWeatherModels.swift
//  NaverWeather
//
//  Created by Peter on 12/11/25.
//

import Foundation

// MARK: - Autocomplete Models

/// 자동완성 응답 모델
struct AutocompleteResponse: Codable {
    let items: [[String]]
    let query: [String]
}

/// 지역 정보 모델 (자동완성용)
struct Location: Codable, Identifiable {
    let id: String
    let name: String
    let fullName: String
    let type: String
    
    init(from array: [String]) {
        // items 배열의 각 항목: [지역명, 전체경로, ID, 타입 등]
        self.id = array.indices.contains(2) ? array[2] : ""
        self.name = array.first ?? ""
        self.fullName = array.indices.contains(1) ? array[1] : ""
        self.type = array.indices.contains(3) ? array[3] : ""
    }
}

// MARK: - Search Region Models

/// 지역 검색 응답 모델
struct SearchRegionResponse: Codable {
    let worldKeywordSearchResultList: [RegionResult]?
    let keywordSearchResultList: [RegionResult]?
    let keyword: String?
    let keywordEncode: String?
    let regexKeyword: String?
    
    enum CodingKeys: String, CodingKey {
        case worldKeywordSearchResultList
        case keywordSearchResultList
        case keyword
        case keywordEncode
        case regexKeyword
    }
}

/// 지역 검색 결과
struct RegionResult: Codable     {
    let regionType: String
    let regionCode: String
    let regionName: String
    let regionNameAlias: String?
    let lareaName: String
    let mareaName: String
    let sareaName: String
    let regionDetailName: String
    let regionNclkCode: String
    let regionClassType: String
}

// MARK: - Nation Forecast Models

/// 국가 예보 요청 파라미터
struct NationForecastQuery: Codable {
    let nationFcast: NationForecastParam
    
    struct NationForecastParam: Codable {
        let aplYmd: String      // 적용 날짜 (YYYYMMDD)
        let hdayType: String    // 시간대 (am/pm)
    }
}

/// 국가 예보 응답 모델
struct NationForecastResponse: Codable {
    let result: NationForecastResult?
    let message: String?
    
    enum CodingKeys: String, CodingKey {
        case result = "result"
        case message = "msg"
    }
}
/// 국가 예보 응답 모델
struct GetNationForecastResponse: Codable {
    let result: NationForecastResult?
    let message: String?
    
    enum CodingKeys: String, CodingKey {
        case result = "results"
        case message = "msg"
    }
}

/// 국가 예보 결과
struct NationForecastResult: Codable {
    let nationFcast: [String: ForecastItem]?
    
    struct ForecastItem: Codable, Identifiable {
        var id: String { regionId }
        
        let regionId: String
        let regionName: String
        let temperature: String?
        let weatherIcon: String?
        let weatherDescription: String?
        let rainfall: String?
        
        enum CodingKeys: String, CodingKey {
            case regionId
            case regionName
            case temperature = "temp"
            case weatherIcon = "wIcon"
            case weatherDescription = "wDesc"
            case rainfall = "rain"
        }
    }
}
