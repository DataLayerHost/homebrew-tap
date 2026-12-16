cask "scanbarcode" do
  version "0.1.4"

  on_macos do
    arch arm: "arm64", intel: "x86_64"
    sha256 arm: "ee329836f628a7d1792cef949717a55c63382886e4183df9036279798d19db11", intel: "e1b36a51cfdbdd64d6fe7bb4b88176011ab79bddfcd8cc9b956a693da6153d65"
    url "https://github.com/DataLayerHost/ScanBarcode/releases/download/0.1.4/ScanBarcode-0.1.4-macos-#{arch}.zip"

    app "ScanBarcode.app"
  end

  on_linux do
    arch arm: "-arm64"
    sha256 arm64_linux: "c8f5dad01a125dc78fa716d32e78e35f9d20db0d4b3c3286ad9c924a4f78a620", x86_64_linux: "3fcfb60caf196d53aa6048e69221e2f8949f287d0046b3a059109841679506a1"
    url "https://github.com/DataLayerHost/ScanBarcode/releases/download/0.1.4/ScanBarcode-0.1.4-linux#{arch}.tar.gz"

    binary "ScanBarcode-#{version}-linux#{arch}/ScanBarcode", target: "scanbarcode"
  end

  name "ScanBarcode"
  desc "Desktop barcode and QR code scanner"
  homepage "https://github.com/DataLayerHost/ScanBarcode"
end
