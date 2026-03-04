//
//  MovieListViewModel.swift
//  MoviesAppUIKit
//
//  Created by Manyuchi, Carrington C on 2026/03/03.
//

import Foundation
import Combine

class MovieListViewModel {
    @Published private(set) var movies: [Movie] = []
    @Published var loadingCompleted = false
    private var cancellables: Set<AnyCancellable> = []
    private let httpClient: HTTPClient
    
    private var searchSubject = CurrentValueSubject<String, Never>("")
    
    init(httpClient: HTTPClient) {
        self.httpClient = httpClient
        setupSearchPublisher()
    }
    
    private func setupSearchPublisher() {
        searchSubject
            .debounce(for: 0.5, scheduler: DispatchQueue.main)
            .sink { [weak self] searchText in
                self?.loadMovies(search: searchText)
            }.store(in: &cancellables)
    }
    
    func setSearchtext(_ searchText: String) {
        searchSubject.send(searchText)
    }
    
    func loadMovies(search: String) {
        httpClient.fetchMoviews(search: search)
            .sink { [weak self] completion in
                switch completion {
                case .finished:
                    self?.loadingCompleted = true
                case .failure(let error):
                    print(error)
                }
            } receiveValue: { [weak self] movies in
                self?.movies = movies
            }.store(in: &cancellables)

    }
}
