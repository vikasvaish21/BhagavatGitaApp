//
//  AppDependencyContainer.swift
//  BhagavadGita
//
//  Created by Vikas Vaish on 09/10/26.
//

import Foundation


final class AppContainer {
    let apiClient: APIClient
    let gitaRepository: GitaRepository
    
    init() {
        let apiClient = APIClient()
        self.apiClient = apiClient
        self.gitaRepository = GitaRepository(apiService: apiClient)
    }
}
