//
//  NaverWeatherError.swift
//  NaverWeather
//
//  Created by Peter on 12/11/25.
//

import Foundation

/// 네이버 날씨 API 에러
enum NaverWeatherError: LocalizedError {
    case invalidURL
    case invalidResponse
    case decodingError(Error)
    case networkError(Error)
    case httpError(statusCode: Int)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "잘못된 URL입니다."
        case .invalidResponse:
            return "응답을 처리할 수 없습니다."
        case .decodingError(let error):
            return "데이터 파싱 실패: \(error.localizedDescription)"
        case .networkError(let error):
            return "네트워크 오류: \(error.localizedDescription)"
        case .httpError(let statusCode):
            return "HTTP 오류: \(statusCode)"
        }
    }
}
