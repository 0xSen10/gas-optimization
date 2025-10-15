// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/sol/NFTMarket.sol";
import "../src/sol/MyFirstNFT.sol";
import "../src/sol/SENERC20V2.sol";

contract NFTMarketGasTest is Test {
    NFTMarket public market;
    MyFirstNFT public nft;
    SENERC20V2 public token;
    
    address public owner = address(0x1);
    address public seller = address(0x2);
    address public buyer = address(0x3);
    
    uint256 public tokenId1 = 1;
    uint256 public tokenId2 = 2;

    function setUp() public {
        // 部署合约
        vm.startPrank(owner);
        nft = new MyFirstNFT();
        token = new SENERC20V2();
        market = new NFTMarket(address(nft), address(token));
        vm.stopPrank();

        // 设置初始状态
        _setupInitialState();
    }

    function _setupInitialState() internal {
        // 铸造NFT给卖家
        vm.startPrank(owner);
        nft.mint(seller);
        nft.mint(seller);
        vm.stopPrank();

        // 转移代币给买家
        vm.startPrank(owner);
        token.transfer(buyer, 1000);
        vm.stopPrank();

        // 卖家授权市场合约
        vm.prank(seller);
        nft.setApprovalForAll(address(market), true);

        // 买家授权代币
        vm.prank(buyer);
        token.approve(address(market), type(uint256).max);
    }

    function testListNFT() public {
        vm.prank(seller);
        market.list(tokenId1, 100);
        
        // 验证上架成功
        (address listedSeller, uint256 price, bool isActive) = market.listings(tokenId1);
        assertEq(listedSeller, seller);
        assertEq(price, 100);
        assertTrue(isActive);
    }

    function testDelistNFT() public {
        // 先上架
        vm.prank(seller);
        market.list(tokenId1, 100);

        // 取消上架
        vm.prank(seller);
        market.delist(tokenId1);

        // 验证已取消
        (, , bool isActive) = market.listings(tokenId1);
        assertFalse(isActive);
    }

    function testBuyNFT() public {
        // 上架
        vm.prank(seller);
        market.list(tokenId1, 100);

        // 购买
        vm.prank(buyer);
        market.buyNFT(tokenId1);

        // 验证NFT转移
        assertEq(nft.ownerOf(tokenId1), buyer);
    }

    function testTokensReceived() public {
        // 上架
        vm.prank(seller);
        market.list(tokenId1, 100);

        // 通过代币回调购买
        vm.prank(buyer);
        bytes memory data = abi.encode(tokenId1);
        token.transferWithCallback(address(market), 100, data);

        // 验证NFT转移
        assertEq(nft.ownerOf(tokenId1), buyer);
    }

    function testMultipleOperations() public {
        // 测试多个操作
        vm.startPrank(seller);
        market.list(tokenId1, 100);
        market.list(tokenId2, 200);
        market.delist(tokenId1);
        vm.stopPrank();

        vm.prank(buyer);
        market.buyNFT(tokenId2);

        assertEq(nft.ownerOf(tokenId2), buyer);
    }

    function testViewFunctions() public {
        // 上架
        vm.prank(seller);
        market.list(tokenId1, 100);

        // 测试视图函数
        NFTMarket.Listing memory listing = market.getListing(tokenId1);
        assertTrue(market.isNFTForSale(tokenId1));
        assertEq(market.getNFTPrice(tokenId1), 100);
    }
}