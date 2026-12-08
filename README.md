# Gymshark Catalogue

An iOS app built with SwiftUI for the Gymshark technical challenge. It uses the supplied product API to display a catalogue and lets users select a product to view its details.

## Features

- Product grid with images, names, prices, colours and labels.
- Product details with a swipeable image gallery, stock status and available sizes.
- Product descriptions presented in a bottom sheet, with HTML converted into readable sections and bullet points.
- Loading, empty and error states, including the option to retry a failed request.
- Placeholders for unavailable images, with HTTP and in-memory image caching.

## Screenshots

<p align="center">
  <img src="Screenshots/catalogue.png" width="240" alt="Product catalogue" />
 <img src="Screenshots/catalogue2.png" width="240" alt="Product catalogue" />
  <img src="Screenshots/product-detail.png" width="240" alt="Product detail" />
<img src="Screenshots/product-detail2.png" width="240" alt="Product detail" />
  <img src="Screenshots/description.png" width="240" alt="Product description" />
 <img src="Screenshots/description2.png" width="240" alt="Product description" />
</p>

## Getting started

The project was created using Xcode 27.1 and targets iOS 16.0 or later. It has no third-party dependencies and requires an internet connection to fetch live product data.

```bash
git clone https://github.com/Omzy1/gymshark-catalog-ios.git
cd gymshark-catalog-ios
open GymsharkCatalog/GymsharkCatalog.xcodeproj
```

Select the `GymsharkCatalog` scheme and an iPhone simulator, then press `Cmd + R`. If running on a physical device, configure your development team under Signing & Capabilities if required.

[Product API](https://cdn.develop.gymshark.com/training/mock-product-responses/algolia-example-payload.json)

## Architecture

I chose MVVM to keep the UI separate from networking and presentation logic. Given the size of the app, I kept everything in a single application module rather than introducing additional packages or repository layers.

```text
ProductListView
    └── ProductListViewModel
        └── ProductServicing
            └── ProductService
                └── HTTPClient
                    └── URLSession
```

`HTTPClient` handles requests and HTTP status codes, while `ProductService` decodes the response into product models. The ViewModel depends on the `ProductServicing` protocol, which allows the service to be replaced in tests and SwiftUI previews.

The detail screen receives the selected product directly from the catalogue. Since the API already provides the required information, there is no need for another network request or a separate detail ViewModel.

## Testing

Run the tests in Xcode using `Cmd + U`.

The XCTest suite covers HTTP response validation, JSON decoding, image URL fallback, gallery ordering, service failures, ViewModel states and retry behaviour, and description grouping.

I used a custom `URLProtocol` stub to test networking without calling the live API, and a mock product service to test the ViewModel independently. SwiftUI previews also use sample product data.

## Implementation decisions

- I used a state enum in the ViewModel to keep loading, success and failure states mutually exclusive.
- `URLCache` handles HTTP response caching, while `NSCache` allows images to be reused between the catalogue and detail screens. Images are prepared asynchronously at a smaller size to reduce processing and memory overhead.
- Product descriptions are converted from HTML using Apple's native importer and grouped into sections based on their content.
- The iPhone app is portrait-only to keep the browsing experience consistent within the scope of the challenge.

## Assumptions and limitations

The API does not specify a currency or price unit, so I display the supplied values in GBP without conversion. I would confirm this with the API provider in a production application.
The descriptions are grouped using keyword-based rules because the API does not supply structured sections. This means some content may be categorised incorrectly, and not all original HTML styling is retained.
During testing on a physical device, I noticed some initial scrolling lag. Asynchronous thumbnail preparation improved this, but did not eliminate it. With more time, I would use Instruments to identify the remaining bottleneck before making further changes to the image-loading implementation.
I would also add automated navigation and image-loading tests, review accessibility further and consider image request deduplication and cache expiry. Offline browsing is not supported.
## AI usage
I used ChatGPT during development to explore implementation approaches, assist with code and edge cases test generation, troubleshoot issues and review potential improvements. I reviewed, adapted and tested the implementation throughout development, making decisions based on the scope of the challenge and the behaviour of the application. ChatGPT also assisted with this README.
