// Codegen smoke test for Embedded Swift rendering.
//
// The library's bare-metal CI (`--triple wasm32-unknown-none-wasm` with
// `-emit-empty-object-file`) only type-checks; it never specializes/emits the
// byte-buffer rendering path, so it cannot catch a codegen crash. This executable
// forces that codegen. Build & run it against a wasm *embedded* SDK, e.g.:
//
//   swift sdk list        # find an installed *_wasm-embedded SDK
//   swift build --product EmbeddedRenderCheck --swift-sdk <name>_wasm-embedded
//   wasmkit run .build/wasm32-unknown-wasip1/debug/EmbeddedRenderCheck.wasm
//
// Expected output:
//   <div class="card" style="color:red"><p>hello &lt;world&gt; &amp; "friends"</p>...</div>

import Elementary
import ElementarySVG

// A small tree that exercises: element tags, attributes (incl. class/style merging &
// escaping), nested content, text escaping, and SVG self-closing tags — the code paths
// that flow through `[UInt8].appendToken` and `HTMLTextRenderer` during codegen.
struct Icon: SVGContent {
    var body: some SVGContent {
        SVG.g(.class("layer")) {
            SVG.rect(.class("bg"))
            SVG.circle()
        }
    }
}

let page = div(.class("card"), .style(["color": "red"])) {
    p { "hello <world> & \"friends\"" }
    SVG.svg(.class("icon")) {
        Icon()
    }
}

let html = page.render()
print(html)

// Fail loudly if rendering ever silently produces nothing.
precondition(!html.isEmpty, "render() produced empty output")
