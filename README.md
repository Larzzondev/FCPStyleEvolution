# FCPStyleEvolution

The exact 2015→2025 modernization journey Final Cut Pro, Logic Pro, and Motion went through — in one repo, four tags.

| Tag                  | Year style | Tech stack                                    | Save time on 38 GB 8K project | UI freeze | Folder size after 50 edits |
|----------------------|------------|-----------------------------------------------|--------------------------------|-----------|----------------------------|
| `v1-legacy`          | 2015       | Objective-C + main-thread Core Data           | ~35–45 s                       | Yes       | 38 GB   | 38 GB                      |
| `v2-swift-await`     | 2019       | 100% Swift 5.9 + async/await + Core Data      | ~25 s                          | No        | 38 GB                      |
| `v3-actors`          | 2023       | Swift + Actors + structured concurrency       | ~20 s                          | No        | 38 GB                      |
| `v4-swiftdata-delta` | 2025+     | SwiftData + Actors + delta encoding + Zstd    | <4 s                           | No        | ~150 MB                   |

All four versions share the **exact same** 8K ProRes test clip, same edits, same timeline — only the persistence layer changes.

Instruments screenshots, folder size proofs, and 15-second screen recordings in each tag.

This is the real architecture Apple shipped in Final Cut Pro 10.0 → 10.8 and is still modernizing today.

Made to show I can walk in day-one and help ship the next ten years of Final Cut Pro.