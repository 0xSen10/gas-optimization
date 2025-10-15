[⠊] Compiling...
No files changed, compilation skipped

Ran 6 tests for test/NFTMarketTest.t.sol:NFTMarketGasTest
[PASS] testBuyNFT() (gas: 165670)
Traces:
  [185570] NFTMarketGasTest::testBuyNFT()
    ├─ [0] VM::prank(SHA-256: [0x0000000000000000000000000000000000000002])
    │   └─ ← [Return]
    ├─ [81979] NFTMarket::list(1, 100000000000000000000 [1e20])
    │   ├─ [3093] MyFirstNFT::ownerOf(1) [staticcall]
    │   │   └─ ← [Return] SHA-256: [0x0000000000000000000000000000000000000002]
    │   ├─ [3286] MyFirstNFT::isApprovedForAll(SHA-256: [0x0000000000000000000000000000000000000002], NFTMarket: [0xc051134F56d56160E8c8ed9bB3c439c78AB27cCc]) [
staticcall]                                                                                                                                                         │   │   └─ ← [Return] true
    │   ├─ emit NFTListed(tokenId: 1, seller: SHA-256: [0x0000000000000000000000000000000000000002], price: 100000000000000000000 [1e20])
    │   └─ ← [Stop]
    ├─ [0] VM::prank(RIPEMD-160: [0x0000000000000000000000000000000000000003])
    │   └─ ← [Return]
    ├─ [83092] NFTMarket::buyNFT(1)
    │   ├─ [1286] MyFirstNFT::isApprovedForAll(SHA-256: [0x0000000000000000000000000000000000000002], NFTMarket: [0xc051134F56d56160E8c8ed9bB3c439c78AB27cCc]) [
staticcall]                                                                                                                                                         │   │   └─ ← [Return] true
    │   ├─ [33161] SENERC20V2::transferFrom(RIPEMD-160: [0x0000000000000000000000000000000000000003], SHA-256: [0x0000000000000000000000000000000000000002], 100
000000000000000000 [1e20])                                                                                                                                          │   │   ├─ emit Transfer(from: RIPEMD-160: [0x0000000000000000000000000000000000000003], to: SHA-256: [0x0000000000000000000000000000000000000002], value: 1
00000000000000000000 [1e20])                                                                                                                                        │   │   └─ ← [Return] true
    │   ├─ [37237] MyFirstNFT::safeTransferFrom(SHA-256: [0x0000000000000000000000000000000000000002], RIPEMD-160: [0x0000000000000000000000000000000000000003],
 1)                                                                                                                                                                 │   │   ├─ emit Transfer(from: SHA-256: [0x0000000000000000000000000000000000000002], to: RIPEMD-160: [0x0000000000000000000000000000000000000003], tokenId:
 1)                                                                                                                                                                 │   │   └─ ← [Stop]
    │   ├─ emit NFTPurchased(tokenId: 1, buyer: RIPEMD-160: [0x0000000000000000000000000000000000000003], seller: SHA-256: [0x0000000000000000000000000000000000
000002], price: 100000000000000000000 [1e20])                                                                                                                       │   └─ ← [Stop]
    ├─ [1093] MyFirstNFT::ownerOf(1) [staticcall]
    │   └─ ← [Return] RIPEMD-160: [0x0000000000000000000000000000000000000003]
    └─ ← [Stop]

[PASS] testDelistNFT() (gas: 82117)
Traces:
  [102017] NFTMarketGasTest::testDelistNFT()
    ├─ [0] VM::prank(SHA-256: [0x0000000000000000000000000000000000000002])
    │   └─ ← [Return]
    ├─ [81979] NFTMarket::list(1, 100000000000000000000 [1e20])
    │   ├─ [3093] MyFirstNFT::ownerOf(1) [staticcall]
    │   │   └─ ← [Return] SHA-256: [0x0000000000000000000000000000000000000002]
    │   ├─ [3286] MyFirstNFT::isApprovedForAll(SHA-256: [0x0000000000000000000000000000000000000002], NFTMarket: [0xc051134F56d56160E8c8ed9bB3c439c78AB27cCc]) [
staticcall]                                                                                                                                                         │   │   └─ ← [Return] true
    │   ├─ emit NFTListed(tokenId: 1, seller: SHA-256: [0x0000000000000000000000000000000000000002], price: 100000000000000000000 [1e20])
    │   └─ ← [Stop]
    ├─ [0] VM::prank(SHA-256: [0x0000000000000000000000000000000000000002])
    │   └─ ← [Return]
    ├─ [2957] NFTMarket::delist(1)
    │   ├─ emit NFTDelisted(tokenId: 1, seller: SHA-256: [0x0000000000000000000000000000000000000002])
    │   └─ ← [Stop]
    ├─ [1401] NFTMarket::listings(1) [staticcall]
    │   └─ ← [Return] SHA-256: [0x0000000000000000000000000000000000000002], 100000000000000000000 [1e20], false
    └─ ← [Stop]

[PASS] testListNFT() (gas: 97924)
Traces:
  [97924] NFTMarketGasTest::testListNFT()
    ├─ [0] VM::prank(SHA-256: [0x0000000000000000000000000000000000000002])
    │   └─ ← [Return]
    ├─ [81979] NFTMarket::list(1, 100000000000000000000 [1e20])
    │   ├─ [3093] MyFirstNFT::ownerOf(1) [staticcall]
    │   │   └─ ← [Return] SHA-256: [0x0000000000000000000000000000000000000002]
    │   ├─ [3286] MyFirstNFT::isApprovedForAll(SHA-256: [0x0000000000000000000000000000000000000002], NFTMarket: [0xc051134F56d56160E8c8ed9bB3c439c78AB27cCc]) [
staticcall]                                                                                                                                                         │   │   └─ ← [Return] true
    │   ├─ emit NFTListed(tokenId: 1, seller: SHA-256: [0x0000000000000000000000000000000000000002], price: 100000000000000000000 [1e20])
    │   └─ ← [Stop]
    ├─ [1401] NFTMarket::listings(1) [staticcall]
    │   └─ ← [Return] SHA-256: [0x0000000000000000000000000000000000000002], 100000000000000000000 [1e20], true
    └─ ← [Stop]

[PASS] testMultipleOperations() (gas: 228295)
Traces:
  [268095] NFTMarketGasTest::testMultipleOperations()
    ├─ [0] VM::startPrank(SHA-256: [0x0000000000000000000000000000000000000002])
    │   └─ ← [Return]
    ├─ [81979] NFTMarket::list(1, 100000000000000000000 [1e20])
    │   ├─ [3093] MyFirstNFT::ownerOf(1) [staticcall]
    │   │   └─ ← [Return] SHA-256: [0x0000000000000000000000000000000000000002]
    │   ├─ [3286] MyFirstNFT::isApprovedForAll(SHA-256: [0x0000000000000000000000000000000000000002], NFTMarket: [0xc051134F56d56160E8c8ed9bB3c439c78AB27cCc]) [
staticcall]                                                                                                                                                         │   │   └─ ← [Return] true
    │   ├─ emit NFTListed(tokenId: 1, seller: SHA-256: [0x0000000000000000000000000000000000000002], price: 100000000000000000000 [1e20])
    │   └─ ← [Stop]
    ├─ [75479] NFTMarket::list(2, 200000000000000000000 [2e20])
    │   ├─ [3093] MyFirstNFT::ownerOf(2) [staticcall]
    │   │   └─ ← [Return] SHA-256: [0x0000000000000000000000000000000000000002]
    │   ├─ [1286] MyFirstNFT::isApprovedForAll(SHA-256: [0x0000000000000000000000000000000000000002], NFTMarket: [0xc051134F56d56160E8c8ed9bB3c439c78AB27cCc]) [
staticcall]                                                                                                                                                         │   │   └─ ← [Return] true
    │   ├─ emit NFTListed(tokenId: 2, seller: SHA-256: [0x0000000000000000000000000000000000000002], price: 200000000000000000000 [2e20])
    │   └─ ← [Stop]
    ├─ [2957] NFTMarket::delist(1)
    │   ├─ emit NFTDelisted(tokenId: 1, seller: SHA-256: [0x0000000000000000000000000000000000000002])
    │   └─ ← [Stop]
    ├─ [0] VM::stopPrank()
    │   └─ ← [Return]
    ├─ [0] VM::prank(RIPEMD-160: [0x0000000000000000000000000000000000000003])
    │   └─ ← [Return]
    ├─ [83092] NFTMarket::buyNFT(2)
    │   ├─ [1286] MyFirstNFT::isApprovedForAll(SHA-256: [0x0000000000000000000000000000000000000002], NFTMarket: [0xc051134F56d56160E8c8ed9bB3c439c78AB27cCc]) [
staticcall]                                                                                                                                                         │   │   └─ ← [Return] true
    │   ├─ [33161] SENERC20V2::transferFrom(RIPEMD-160: [0x0000000000000000000000000000000000000003], SHA-256: [0x0000000000000000000000000000000000000002], 200
000000000000000000 [2e20])                                                                                                                                          │   │   ├─ emit Transfer(from: RIPEMD-160: [0x0000000000000000000000000000000000000003], to: SHA-256: [0x0000000000000000000000000000000000000002], value: 2
00000000000000000000 [2e20])                                                                                                                                        │   │   └─ ← [Return] true
    │   ├─ [37237] MyFirstNFT::safeTransferFrom(SHA-256: [0x0000000000000000000000000000000000000002], RIPEMD-160: [0x0000000000000000000000000000000000000003],
 2)                                                                                                                                                                 │   │   ├─ emit Transfer(from: SHA-256: [0x0000000000000000000000000000000000000002], to: RIPEMD-160: [0x0000000000000000000000000000000000000003], tokenId:
 2)                                                                                                                                                                 │   │   └─ ← [Stop]
    │   ├─ emit NFTPurchased(tokenId: 2, buyer: RIPEMD-160: [0x0000000000000000000000000000000000000003], seller: SHA-256: [0x0000000000000000000000000000000000
000002], price: 200000000000000000000 [2e20])                                                                                                                       │   └─ ← [Stop]
    ├─ [1093] MyFirstNFT::ownerOf(2) [staticcall]
    │   └─ ← [Return] RIPEMD-160: [0x0000000000000000000000000000000000000003]
    └─ ← [Stop]

[PASS] testTokensReceived() (gas: 174674)
Traces:
  [214474] NFTMarketGasTest::testTokensReceived()
    ├─ [0] VM::prank(SHA-256: [0x0000000000000000000000000000000000000002])
    │   └─ ← [Return]
    ├─ [81979] NFTMarket::list(1, 100000000000000000000 [1e20])
    │   ├─ [3093] MyFirstNFT::ownerOf(1) [staticcall]
    │   │   └─ ← [Return] SHA-256: [0x0000000000000000000000000000000000000002]
    │   ├─ [3286] MyFirstNFT::isApprovedForAll(SHA-256: [0x0000000000000000000000000000000000000002], NFTMarket: [0xc051134F56d56160E8c8ed9bB3c439c78AB27cCc]) [
staticcall]                                                                                                                                                         │   │   └─ ← [Return] true
    │   ├─ emit NFTListed(tokenId: 1, seller: SHA-256: [0x0000000000000000000000000000000000000002], price: 100000000000000000000 [1e20])
    │   └─ ← [Stop]
    ├─ [0] VM::prank(RIPEMD-160: [0x0000000000000000000000000000000000000003])
    │   └─ ← [Return]
    ├─ [106333] SENERC20V2::transferWithCallback(NFTMarket: [0xc051134F56d56160E8c8ed9bB3c439c78AB27cCc], 100000000000000000000 [1e20], 0x0000000000000000000000
000000000000000000000000000000000000000001)                                                                                                                         │   ├─ emit Transfer(from: RIPEMD-160: [0x0000000000000000000000000000000000000003], to: NFTMarket: [0xc051134F56d56160E8c8ed9bB3c439c78AB27cCc], value: 100
000000000000000000 [1e20])                                                                                                                                          │   ├─ [74155] NFTMarket::tokensReceived(RIPEMD-160: [0x0000000000000000000000000000000000000003], 100000000000000000000 [1e20], 0x0000000000000000000000000
000000000000000000000000000000000000001)                                                                                                                            │   │   ├─ [1286] MyFirstNFT::isApprovedForAll(SHA-256: [0x0000000000000000000000000000000000000002], NFTMarket: [0xc051134F56d56160E8c8ed9bB3c439c78AB27cCc
]) [staticcall]                                                                                                                                                     │   │   │   └─ ← [Return] true
    │   │   ├─ [25723] SENERC20V2::transfer(SHA-256: [0x0000000000000000000000000000000000000002], 100000000000000000000 [1e20])
    │   │   │   ├─ emit Transfer(from: NFTMarket: [0xc051134F56d56160E8c8ed9bB3c439c78AB27cCc], to: SHA-256: [0x0000000000000000000000000000000000000002], value
: 100000000000000000000 [1e20])                                                                                                                                     │   │   │   └─ ← [Return] true
    │   │   ├─ [37237] MyFirstNFT::safeTransferFrom(SHA-256: [0x0000000000000000000000000000000000000002], RIPEMD-160: [0x00000000000000000000000000000000000000
03], 1)                                                                                                                                                             │   │   │   ├─ emit Transfer(from: SHA-256: [0x0000000000000000000000000000000000000002], to: RIPEMD-160: [0x0000000000000000000000000000000000000003], toke
nId: 1)                                                                                                                                                             │   │   │   └─ ← [Stop]
    │   │   ├─ emit NFTPurchased(tokenId: 1, buyer: RIPEMD-160: [0x0000000000000000000000000000000000000003], seller: SHA-256: [0x000000000000000000000000000000
0000000002], price: 100000000000000000000 [1e20])                                                                                                                   │   │   └─ ← [Return] true
    │   └─ ← [Return] true
    ├─ [1093] MyFirstNFT::ownerOf(1) [staticcall]
    │   └─ ← [Return] RIPEMD-160: [0x0000000000000000000000000000000000000003]
    └─ ← [Stop]

[PASS] testViewFunctions() (gas: 102001)
Traces:
  [102001] NFTMarketGasTest::testViewFunctions()
    ├─ [0] VM::prank(SHA-256: [0x0000000000000000000000000000000000000002])
    │   └─ ← [Return]
    ├─ [81979] NFTMarket::list(1, 100000000000000000000 [1e20])
    │   ├─ [3093] MyFirstNFT::ownerOf(1) [staticcall]
    │   │   └─ ← [Return] SHA-256: [0x0000000000000000000000000000000000000002]
    │   ├─ [3286] MyFirstNFT::isApprovedForAll(SHA-256: [0x0000000000000000000000000000000000000002], NFTMarket: [0xc051134F56d56160E8c8ed9bB3c439c78AB27cCc]) [
staticcall]                                                                                                                                                         │   │   └─ ← [Return] true
    │   ├─ emit NFTListed(tokenId: 1, seller: SHA-256: [0x0000000000000000000000000000000000000002], price: 100000000000000000000 [1e20])
    │   └─ ← [Stop]
    ├─ [1601] NFTMarket::getListing(1) [staticcall]
    ├─ [0] VM::prank(SHA-256: [0x0000000000000000000000000000000000000002])
    │   └─ ← [Return]
    ├─ [81979] NFTMarket::list(1, 100000000000000000000 [1e20])
    │   ├─ [3093] MyFirstNFT::ownerOf(1) [staticcall]
    │   │   └─ ← [Return] SHA-256: [0x0000000000000000000000000000000000000002]
    │   ├─ [3286] MyFirstNFT::isApprovedForAll(SHA-256: [0x0000000000000000000000000000000000000002], NFTMarket: [0xc051134F56d56160E8c8ed9bB3c439c78AB27cCc]) [
staticcall]                                                                                                                                                         │   │   └─ ← [Return] true
    │   ├─ emit NFTListed(tokenId: 1, seller: SHA-256: [0x0000000000000000000000000000000000000002], price: 100000000000000000000 [1e20])
    │   └─ ← [Stop]
