// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/sol/NFTMarket.sol";
import "../src/sol/MyFirstNFT.sol";
import "../src/sol/SENERC20V2.sol";

contract DeployNFTMarket is Script {
    // 网络配置
    address public deployer;
    
    // 部署的合约地址
    address public nftAddress;
    address public tokenAddress;
    address public marketAddress;
    
    function run() external {
        // 从环境变量获取部署者私钥
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        
        // 开始广播交易
        vm.startBroadcast(deployerPrivateKey);
        
        // 部署流程
        _deployContracts();
        
        // 初始化设置
        _setupContracts();
        
        vm.stopBroadcast();
        
        // 输出部署结果
        _logDeployment();
    }

    function _deployContracts() internal {
        deployer = vm.addr(vm.envUint("PRIVATE_KEY"));
        
        console.log("Deploying contracts with deployer:", deployer);
        console.log("==========================================");
        
        // 1. 部署 NFT 合约
        console.log("1. Deploying MyFirstNFT...");
        MyFirstNFT nft = new MyFirstNFT();
        nftAddress = address(nft);
        console.log("   MyFirstNFT deployed at:", nftAddress);
        
        // 2. 部署代币合约
        console.log("2. Deploying SENERC20V2...");
        SENERC20V2 token = new SENERC20V2();
        tokenAddress = address(token);
        console.log("   SENERC20V2 deployed at:", tokenAddress);
        
        // 3. 部署市场合约
        console.log("3. Deploying NFTMarket...");
        NFTMarket market = new NFTMarket(nftAddress, tokenAddress);
        marketAddress = address(market);
        console.log("   NFTMarket deployed at:", marketAddress);
    }

    function _setupContracts() internal {
        MyFirstNFT nft = MyFirstNFT(nftAddress);
        SENERC20V2 token = SENERC20V2(tokenAddress);
        
        console.log("\nSetting up contracts...");
        console.log("==========================================");
        
        // 给部署者铸造一些 NFT 用于测试
        console.log("1. Minting test NFTs to deployer...");
        for (uint256 i = 0; i < 3; i++) {
            nft.mint(deployer);
        }
        console.log("   Minted 3 NFTs to deployer");
        
        // 给其他测试地址分配代币
        address testUser1 = address(0x123);
        address testUser2 = address(0x456);
        
        console.log("2. Distributing tokens to test addresses...");
        token.transfer(testUser1, 1000 ether);
        token.transfer(testUser2, 1000 ether);
        console.log("   Transferred 1000 tokens to test users");
        
        // 授权市场合约管理 NFT
        console.log("3. Approving market contract for NFT management...");
        nft.setApprovalForAll(marketAddress, true);
        console.log("   Approved market to manage all NFTs");
    }

    function _logDeployment() internal {
        console.log("\n Deployment Completed Successfully!");
        console.log("==========================================");
        console.log("MyFirstNFT:     ", nftAddress);
        console.log("SENERC20V2:     ", tokenAddress);
        console.log("NFTMarket:      ", marketAddress);
        console.log("Deployer:       ", deployer);
        console.log("==========================================");
        
        // 保存部署信息到文件
        string memory deploymentInfo = string(abi.encodePacked(
            "DEPLOYMENT_INFO\n",
            "===============\n",
            "MyFirstNFT: ", vm.toString(nftAddress), "\n",
            "SENERC20V2: ", vm.toString(tokenAddress), "\n", 
            "NFTMarket: ", vm.toString(marketAddress), "\n",
            "Deployer: ", vm.toString(deployer), "\n",
            "Network: ", vm.toString(block.chainid), "\n",
            "Block: ", vm.toString(block.number), "\n"
        ));
        
        vm.writeFile("deployment-info.txt", deploymentInfo);
        console.log("Deployment info saved to: deployment-info.txt");
    }
}

// 单独部署 NFTMarket（如果合约已存在）
contract DeployOnlyMarket is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);
        
        // 从环境变量获取已部署的合约地址
        address nftAddress = vm.envAddress("NFT_ADDRESS");
        address tokenAddress = vm.envAddress("TOKEN_ADDRESS");
        
        require(nftAddress != address(0), "NFT_ADDRESS not set");
        require(tokenAddress != address(0), "TOKEN_ADDRESS not set");
        
        console.log("Deploying NFTMarket with:");
        console.log("  NFT Contract:", nftAddress);
        console.log("  Token Contract:", tokenAddress);
        
        NFTMarket market = new NFTMarket(nftAddress, tokenAddress);
        
        console.log("NFTMarket deployed at:", address(market));
        
        vm.stopBroadcast();
    }
}

// 设置脚本 - 用于初始化已部署的合约
contract SetupContracts is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);
        
        address nftAddress = vm.envAddress("NFT_ADDRESS");
        address marketAddress = vm.envAddress("MARKET_ADDRESS");
        
        require(nftAddress != address(0), "NFT_ADDRESS not set");
        require(marketAddress != address(0), "MARKET_ADDRESS not set");
        
        MyFirstNFT nft = MyFirstNFT(nftAddress);
        
        console.log("Setting up contracts...");
        
        // 授权市场合约
        nft.setApprovalForAll(marketAddress, true);
        console.log("Approved market to manage NFTs");
        
        // 铸造测试 NFT
        address deployer = vm.addr(deployerPrivateKey);
        nft.mint(deployer);
        nft.mint(deployer);
        console.log("Minted 2 test NFTs to deployer");
        
        vm.stopBroadcast();
    }
}

// 验证部署的合约
contract VerifyDeployment is Script {
    function run() external view {
        address nftAddress = vm.envAddress("NFT_ADDRESS");
        address tokenAddress = vm.envAddress("TOKEN_ADDRESS"); 
        address marketAddress = vm.envAddress("MARKET_ADDRESS");
        
        console.log("Verifying deployment...");
        console.log("=======================");
        
        if (nftAddress != address(0)) {
            MyFirstNFT nft = MyFirstNFT(nftAddress);
            console.log("MyFirstNFT:");
            console.log("  Address:", nftAddress);
            console.log("  Name:", nft.name());
            console.log("  Symbol:", nft.symbol());
            console.log("  Total Supply:", nft.totalSupply());
        }
        
        if (tokenAddress != address(0)) {
            SENERC20V2 token = SENERC20V2(tokenAddress);
            console.log("SENERC20V2:");
            console.log("  Address:", tokenAddress);
            console.log("  Name:", token.name());
            console.log("  Symbol:", token.symbol());
            address deployer = vm.addr(vm.envUint("PRIVATE_KEY"));
            console.log("  Deployer Balance:", token.balanceOf(deployer) / 1e18, "tokens");
        }
        
        
    }
}