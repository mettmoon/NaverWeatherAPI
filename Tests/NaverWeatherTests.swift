//
//  NaverWeatherTests.swift
//  NaverWeatherTests
//
//  Created by Peter on 12/11/25.
//

import Testing
import Foundation
@testable import NaverWeather

// MARK: - Test Suite

@Suite("네이버 날씨 API 엔드포인트 테스트")
struct NaverWeatherEndpointTests {
    
    @Test("자동완성 엔드포인트 URL 생성")
    func autocompleteEndpointURLGeneration() {
        let endpoint = NaverWeatherEndpoint.autocomplete(query: "서울")
        
        #expect(endpoint.baseURL == "https://ac.weather.naver.com")
        #expect(endpoint.path == "/ac")
        #expect(endpoint.httpMethod == "GET")
        
        let queryItems = endpoint.queryItems
        #expect(queryItems.contains(where: { $0.name == "q" && $0.value == "서울" }))
        #expect(queryItems.contains(where: { $0.name == "r_format" && $0.value == "json" }))
    }
    
    @Test("지역 검색 엔드포인트 URL 생성")
    func searchRegionEndpointURLGeneration() {
        let endpoint = NaverWeatherEndpoint.searchRegion(keyword: "강남")
        
        #expect(endpoint.baseURL == "https://weather.naver.com")
        #expect(endpoint.path == "/search/api/searchRegion")
        #expect(endpoint.httpMethod == "GET")
        
        let queryItems = endpoint.queryItems
        #expect(queryItems.contains(where: { $0.name == "keyword" && $0.value == "강남" }))
    }
    
    @Test("전국 날씨 엔드포인트 URL 생성")
    func nationForecastEndpointURLGeneration() {
        let endpoint = NaverWeatherEndpoint.nationForecast(date: "20260102", timeType: "am")
        
        #expect(endpoint.baseURL == "https://weather.naver.com")
        #expect(endpoint.path == "/choiceApi/api")
        #expect(endpoint.httpMethod == "GET")
        
        let queryItems = endpoint.queryItems
        #expect(queryItems.contains(where: { $0.name == "choiceQuery" }))
    }
}
