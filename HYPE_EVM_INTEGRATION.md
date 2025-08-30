# HypeEVM Integration Guide

This guide explains how to deploy and use the forked Sudoswap contracts with HypeEVM integration.

## Overview

The HypeEVM integration extends Sudoswap's NFT liquidity functionality with:
- **Enhanced fee structures** optimized for HypeEVM
- **Cross-chain bridge support** for NFTs
- **Advanced liquidity mining rewards**
- **Improved pool management** with HypeEVM-specific features

## Architecture

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   Frontend App  │    │ HypeEVMIntegration│    │  HypeEVM       │
│                 │◄──►│                  │◄──►│  Network       │
└─────────────────┘    └──────────────────┘    └─────────────────┘
         │                       │                       │
         │                       │                       │
         ▼                       ▼                       ▼
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│  Sudoswap Core  │    │ HypeEVMFeeCollector│  │  Cross-chain    │
│   Contracts     │    │                  │    │   Bridge        │
└─────────────────┘    └──────────────────┘    └─────────────────┘
```

## Prerequisites

1. **Node.js** (v18+)
2. **Hardhat** development environment
3. **MetaMask** or compatible wallet
4. **HypeEVM testnet/mainnet access**
5. **Private key** for deployment

## Setup

### 1. Install Dependencies

```bash
npm install
```

### 2. Environment Configuration

Copy `env.example` to `.env` and configure:

```bash
# HypeEVM Network Configuration
HYPE_EVM_TESTNET_RPC_URL=https://testnet.hypeevm.com
HYPE_EVM_MAINNET_RPC_URL=https://mainnet.hypeevm.com
HYPE_EVM_EXPLORER_API_KEY=your_api_key_here

# Private Key for Deployment
PRIVATE_KEY=your_private_key_here

# Other networks for testing
ETHEREUM_RPC_URL=https://eth-mainnet.g.alchemy.com/v2/your-api-key
ARBITRUM_RPC_URL=https://arb-mainnet.g.alchemy.com/v2/your-api-key
# ... other networks
```

### 3. Compile Contracts

```bash
npx hardhat compile
```

## Deployment

### 1. Deploy to HypeEVM Testnet

```bash
npx hardhat run scripts/deploy-sudoswap.ts --network hypeevmTestnet
```

### 2. Deploy to HypeEVM Mainnet

```bash
npx hardhat run scripts/deploy-sudoswap.ts --network hypeevm
```

### 3. Update Contract Addresses

After deployment, update the addresses in `src/lib/sudoswap.ts`:

```typescript
hypeevm: {
  factory: '0x...', // Deployed factory address
  router: '0x...',  // Deployed router address
  curves: {
    linear: '0x...',
    exponential: '0x...',
    logarithmic: '0x...',
  },
  hypeEVMIntegration: '0x...', // Deployed integration address
  feeCollector: '0x...',       // Deployed fee collector address
}
```

## Contract Features

### HypeEVMIntegration

- **Pool Creation**: Enhanced pool creation with HypeEVM fees
- **Liquidity Management**: Advanced liquidity tracking and rewards
- **Cross-chain Bridge**: Initiate NFT transfers between chains
- **Fee Collection**: Automated fee collection and distribution

### HypeEVMFeeCollector

- **Fee Distribution**: 30% Treasury, 40% Liquidity, 20% Ecosystem, 10% Development
- **Automated Distribution**: Daily automatic fee distribution
- **Multi-token Support**: ETH and ERC20 token handling
- **Transparency**: Public fee statistics and distribution tracking

## Usage Examples

### 1. Create a Pool

```typescript
import { SudoswapIntegration } from './lib/sudoswap';

const integration = new SudoswapIntegration(provider, chainId);

const poolParams = {
  nft: "0x...", // NFT contract address
  bondingCurve: "0x...", // Curve contract address
  assetRecipient: "0x...", // Recipient address
  poolType: PoolType.TOKEN,
  delta: "1000000000000000000", // 1 ETH
  fee: "25000000000000000", // 0.025 ETH
  spotPrice: "1000000000000000000", // 1 ETH
  initialNFTIDs: ["1", "2", "3"]
};

const pairAddress = await integration.createPool(poolParams);
```

### 2. Add Liquidity

```typescript
await integration.addLiquidity(
  pairAddress,
  ["1", "2"], // NFT IDs
  ethers.utils.parseEther("2.0") // Token amount
);
```

### 3. Cross-chain Bridge

```typescript
await integration.initiateBridge(
  "0x...", // NFT contract
  "123",   // Token ID
  1         // Target chain ID (Ethereum)
);
```

## Testing

### 1. Local Testing

```bash
npx hardhat test
```

### 2. Testnet Testing

```bash
npx hardhat test --network hypeevmTestnet
```

### 3. Gas Reporting

```bash
REPORT_GAS=true npx hardhat test
```

## Monitoring

### 1. Contract Verification

```bash
npx hardhat verify --network hypeevm CONTRACT_ADDRESS
```

### 2. Fee Monitoring

Check fee collection and distribution:

```typescript
const feeStats = await feeCollector.getFeeStats(tokenAddress);
console.log("Collected:", feeStats.collected);
console.log("Distributed:", feeStats.distributed);
```

### 3. Pool Analytics

```typescript
const poolInfo = await integration.getPoolInfo(pairAddress);
console.log("Total Liquidity:", poolInfo.totalLiquidity);
console.log("HypeEVM Fee:", poolInfo.hypeEVMFee);
```

## Security Considerations

1. **Access Control**: Only authorized addresses can call admin functions
2. **Reentrancy Protection**: All external calls are protected
3. **Emergency Functions**: Pause and emergency withdrawal capabilities
4. **Fee Limits**: Configurable fee limits and distribution schedules

## Troubleshooting

### Common Issues

1. **Compilation Errors**: Ensure Solidity version compatibility
2. **Deployment Failures**: Check network configuration and gas settings
3. **Transaction Failures**: Verify contract addresses and permissions
4. **Fee Distribution Issues**: Check minimum distribution amounts

### Debug Commands

```bash
# Check contract size
npx hardhat size-contracts

# Verify deployment
npx hardhat verify --network hypeevm CONTRACT_ADDRESS

# Check gas usage
REPORT_GAS=true npx hardhat test
```

## Network Configuration

### HypeEVM Testnet
- **Chain ID**: 1337
- **RPC URL**: https://testnet.hypeevm.com
- **Explorer**: https://testnet-explorer.hypeevm.com

### HypeEVM Mainnet
- **Chain ID**: 1338
- **RPC URL**: https://mainnet.hypeevm.com
- **Explorer**: https://explorer.hypeevm.com

## Support

For issues and questions:
1. Check the troubleshooting section
2. Review contract logs and events
3. Verify network configuration
4. Test with smaller amounts first

## Future Enhancements

- **Multi-chain bridge support**
- **Advanced reward mechanisms**
- **DAO governance integration**
- **Mobile app support**
- **Analytics dashboard**

## License

MIT License - see LICENSE file for details.
