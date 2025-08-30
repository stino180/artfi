import { HardhatUserConfig } from "hardhat/config";
import "@nomicfoundation/hardhat-toolbox";
import "@nomicfoundation/hardhat-verify";
import "dotenv/config";

const config: HardhatUserConfig = {
  solidity: {
    version: "0.8.20",
    settings: {
      optimizer: {
        enabled: true,
        runs: 200,
      },
      viaIR: true,
    },
  },
  networks: {
    // Local development
    hardhat: {
      chainId: 31337,
      // Uncomment and configure forking when needed
      // forking: {
      //   url: process.env.MAINNET_RPC_URL || "",
      //   blockNumber: 19000000,
      // },
    },
    
    // HypeEVM testnet
    hypeevmTestnet: {
      url: process.env.HYPE_EVM_TESTNET_RPC_URL || "https://testnet.hypeevm.com",
      chainId: 1337, // Replace with actual HypeEVM testnet chain ID
      accounts: process.env.PRIVATE_KEY ? [process.env.PRIVATE_KEY] : [],
      gasPrice: 20000000000, // 20 gwei
    },
    
    // HypeEVM mainnet
    hypeevm: {
      url: process.env.HYPE_EVM_MAINNET_RPC_URL || "https://mainnet.hypeevm.com",
      chainId: 1338, // Replace with actual HypeEVM mainnet chain ID
      accounts: process.env.PRIVATE_KEY ? [process.env.PRIVATE_KEY] : [],
      gasPrice: 20000000000, // 20 gwei
    },
    
    // Other networks for testing
    ethereum: {
      url: process.env.ETHEREUM_RPC_URL || "https://eth-mainnet.g.alchemy.com/v2/your-api-key",
      chainId: 1,
      accounts: process.env.PRIVATE_KEY ? [process.env.PRIVATE_KEY] : [],
    },
    
    arbitrum: {
      url: process.env.ARBITRUM_RPC_URL || "https://arb-mainnet.g.alchemy.com/v2/your-api-key",
      chainId: 42161,
      accounts: process.env.PRIVATE_KEY ? [process.env.PRIVATE_KEY] : [],
    },
    
    polygon: {
      url: process.env.POLYGON_RPC_URL || "https://polygon-mainnet.g.alchemy.com/v2/your-api-key",
      chainId: 137,
      accounts: process.env.PRIVATE_KEY ? [process.env.PRIVATE_KEY] : [],
    },
    
    base: {
      url: process.env.BASE_RPC_URL || "https://mainnet.base.org",
      chainId: 8453,
      accounts: process.env.PRIVATE_KEY ? [process.env.PRIVATE_KEY] : [],
    },
    
    optimism: {
      url: process.env.OPTIMISM_RPC_URL || "https://mainnet.optimism.io",
      chainId: 10,
      accounts: process.env.PRIVATE_KEY ? [process.env.PRIVATE_KEY] : [],
    },
  },
  
  // Etherscan API keys for contract verification
  etherscan: {
    apiKey: {
      // Add your API keys here
      mainnet: process.env.ETHERSCAN_API_KEY || "",
      arbitrum: process.env.ARBISCAN_API_KEY || "",
      polygon: process.env.POLYGONSCAN_API_KEY || "",
      base: process.env.BASESCAN_API_KEY || "",
      optimism: process.env.OPTIMISM_API_KEY || "",
      // Add HypeEVM explorer API key when available
      hypeevm: process.env.HYPE_EVM_EXPLORER_API_KEY || "",
    },
    customChains: [
      {
        network: "hypeevm",
        chainId: 1338, // Replace with actual chain ID
        urls: {
          apiURL: "https://explorer.hypeevm.com/api", // Replace with actual explorer API
          browserURL: "https://explorer.hypeevm.com", // Replace with actual explorer URL
        },
      },
      {
        network: "hypeevmTestnet",
        chainId: 1337, // Replace with actual testnet chain ID
        urls: {
          apiURL: "https://testnet-explorer.hypeevm.com/api", // Replace with actual testnet explorer API
          browserURL: "https://testnet-explorer.hypeevm.com", // Replace with actual testnet explorer URL
        },
      },
    ],
  },
  
  // Gas reporter configuration
  gasReporter: {
    enabled: process.env.REPORT_GAS !== undefined,
    currency: "USD",
    coinmarketcap: process.env.COINMARKETCAP_API_KEY,
  },
  
  // Contract size analysis can be added via hardhat-contract-sizer plugin
  // if needed
  
  // Paths
  paths: {
    sources: "./contracts",
    tests: "./test",
    cache: "./cache",
    artifacts: "./artifacts",
  },
  
  // Compiler settings are configured in the solidity section above
  
  // Mocha test configuration
  mocha: {
    timeout: 40000,
  },
  
  // Hardhat plugins are configured in package.json and imported at the top
};

export default config; 