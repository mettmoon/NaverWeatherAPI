//
//  NaverWeatherAPIClient.swift
//  NaverWeather
//
//  Created by Peter on 12/11/25.
//

import Foundation

/// 네이버 날씨 API 클라이언트
actor NaverWeatherAPIClient {
    
    static let shared = NaverWeatherAPIClient()
    
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    /// API 요청을 수행합니다
    /// - Parameter endpoint: 요청할 엔드포인트
    /// - Returns: 디코딩된 응답 데이터
    func request<T: Decodable>(_ endpoint: NaverWeatherEndpoint) async throws -> T {
        let url = try buildURL(for: endpoint)
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.httpMethod
        
        let (data, response) = try await session.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NaverWeatherError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NaverWeatherError.httpError(statusCode: httpResponse.statusCode)
        }
        
        do {
            let decoder = JSONDecoder()
            return try decoder.decode(T.self, from: data)
        } catch {
            throw NaverWeatherError.decodingError(error)
        }
    }
    
    /// URL을 생성합니다
    private func buildURL(for endpoint: NaverWeatherEndpoint) throws -> URL {
        guard var components = URLComponents(string: endpoint.baseURL + endpoint.path) else {
            throw NaverWeatherError.invalidURL
        }
        
        components.queryItems = endpoint.queryItems
        
        guard let url = components.url else {
            throw NaverWeatherError.invalidURL
        }
        
        return url
    }
}

// MARK: - Convenience Methods

extension NaverWeatherAPIClient {
    
    /// 지역 자동완성 검색을 수행합니다
    /// - Parameter query: 검색어
    /// - Returns: 검색된 지역 목록
    func searchLocations(query: String) async throws -> [Location] {
        let response: AutocompleteResponse = try await request(.autocomplete(query: query))
        return response.items.map { Location(from: $0) }
    }
    
    /// 지역을 검색합니다 (상세 정보 포함)
    /// - Parameter keyword: 검색 키워드
    /// - Returns: 검색된 지역 결과 목록
    func searchRegion(keyword: String) async throws -> [RegionResult] {
        let response: SearchRegionResponse = try await request(.searchRegion(keyword: keyword))
        return response.keywordSearchResultList ?? []
    }
    
    /// 국가 날씨 예보를 가져옵니다
    /// - Parameters:
    ///   - date: 날짜 (YYYYMMDD 형식)
    ///   - timeType: 시간대 ("am" 또는 "pm")
    /// - Returns: 지역별 날씨 예보 목록
    func getNationForecast(date: String, timeType: String = "am") async throws -> [String: NationForecastResult.ForecastItem] {
        let response: GetNationForecastResponse = try await request(.nationForecast(date: date, timeType: timeType))
        return response.result?.nationFcast ?? [:]
    }
}
