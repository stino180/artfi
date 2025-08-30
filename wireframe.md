# NFT Liquidity Pool App - Wireframe & UX Flow

## Site Structure (4-Tab Navigation)
```
[Pools] [Vaults] [Marketplace] [Swap]
```

---

## 1. POOLS PAGE

### Header Section
```
[Logo] [Connect Wallet] [Liquid Notes Balance]
```

### Pool Creation Flow (Simplified Mode)

#### Step 1: Basic Pool Setup
```
┌─────────────────────────────────────┐
│ Create New Pool                     │
├─────────────────────────────────────┤
│ Collection Address: [Input Field]   │
│                                     │
│ Select NFTs from Collection:        │
│ [ ] NFT #1234 (Rare Trait)         │
│ [ ] NFT #5678 (Common)             │
│ [ ] NFT #9012 (Legendary)          │
│                                     │
│ Token to Deposit: [ETH/USDC Dropdown]│
│ Amount: [Input Field] [Max]         │
└─────────────────────────────────────┘
```

#### Step 2: Price Suggestions (Auto-Generated)
```
┌─────────────────────────────────────┐
│ Choose Pool Strategy                │
├─────────────────────────────────────┤
│                                     │
│ 🟢 CONSERVATIVE                     │
│ Starting Price: 2.5 ETH             │
│ Curve: Linear                       │
│ Expected APY: 8-12%                 │
│ Risk: Low                           │
│                                     │
│ 🟡 BALANCED                         │
│ Starting Price: 2.8 ETH             │
│ Curve: Exponential                  │
│ Expected APY: 15-25%                │
│ Risk: Medium                        │
│                                     │
│ 🔴 AGGRESSIVE                       │
│ Starting Price: 3.2 ETH             │
│ Curve: Custom XYK                   │
│ Expected APY: 25-40%                │
│ Risk: High                          │
│                                     │
│ [Create Pool]                       │
└─────────────────────────────────────┘
```

#### Step 3: Pool Dashboard
```
┌─────────────────────────────────────┐
│ My Pool: BAYC #1234 + 10 ETH       │
├─────────────────────────────────────┤
│                                     │
│ Pool Composition:                   │
│ • 1x BAYC NFT (Floor: 2.8 ETH)     │
│ • 10 ETH                            │
│ • Total Value: 12.8 ETH             │
│                                     │
│ Performance:                        │
│ • Fees Earned: 0.45 ETH             │
│ • Calculated APY: 18.5%             │
│ • Pool Volume: 45.2 ETH             │
│                                     │
│ [View on Sudoswap] [Add Liquidity]  │
└─────────────────────────────────────┘
```

### Advanced Mode Toggle
```
[Simple Mode] [Advanced Mode]
```
*Advanced mode shows bonding curve settings, fee percentages, etc.*

---

## 2. VAULTS PAGE

### Vault Overview
```
┌─────────────────────────────────────┐
│ NFT Liquidity Vaults                │
├─────────────────────────────────────┤
│                                     │
│ Total Value Locked: 1,245 ETH       │
│ Average APY: 22.3%                  │
│ Liquid Notes Fee: 0.1%              │
│                                     │
│ [Deposit into Vault]                │
└─────────────────────────────────────┘
```

### Vault Dashboard
```
┌─────────────────────────────────────┐
│ My Vault Shares                     │
├─────────────────────────────────────┤
│                                     │
│ Shares Owned: 1,250                 │
│ Share Price: 1.023 ETH              │
│ Total Value: 1,278.75 ETH           │
│                                     │
│ Current Exposure:                   │
│ • 65% NFTs (Various Collections)    │
│ • 35% ETH                           │
│                                     │
│ [Withdraw] [Claim Fees]             │
└─────────────────────────────────────┘
```

---

## 3. MARKETPLACE PAGE

### Traditional NFT Marketplace
```
┌─────────────────────────────────────┐
│ NFT Marketplace                     │
├─────────────────────────────────────┤
│                                     │
│ Filters: [Collection] [Price] [Traits]│
│                                     │
│ ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐     │
│ │NFT1 │ │NFT2 │ │NFT3 │ │NFT4 │     │
│ │2.8Ξ │ │3.1Ξ │ │2.5Ξ │ │2.9Ξ │     │
│ │[Add]│ │[Add]│ │[Add]│ │[Add]│     │
│ └─────┘ └─────┘ └─────┘ └─────┘     │
│                                     │
│ Cart: 3 items (8.4 ETH) [Checkout]  │
└─────────────────────────────────────┘
```

### Trait Bidding
```
┌─────────────────────────────────────┐
│ Trait Bidding                       │
├─────────────────────────────────────┤
│                                     │
│ Trait: "Blue Eyes"                  │
│ Current Bid: 0.8 ETH                │
│ Your Bid: [Input] ETH               │
│                                     │
│ [Place Bid]                         │
└─────────────────────────────────────┘
```

---

## 4. SWAP PAGE (Uniswap-Style)

### Instant NFT Swap
```
┌─────────────────────────────────────┐
│ Instant NFT Swap                    │
├─────────────────────────────────────┤
│                                     │
│ From:                               │
│ [Select NFT from Wallet]            │
│ BAYC #1234                          │
│                                     │
│ To:                                 │
│ [ETH]                               │
│                                     │
│ Top Offer: 2.85 ETH                 │
│ (Based on best pool bid)            │
│                                     │
│ [Swap]                              │
└─────────────────────────────────────┘
```

### NFT Portfolio View
```
┌─────────────────────────────────────┐
│ Your NFTs                           │
├─────────────────────────────────────┤
│                                     │
│ BAYC #1234: 2.85 ETH [Swap]         │
│ Doodle #456: 1.2 ETH [Swap]         │
│ Azuki #789: 3.1 ETH [Swap]          │
│                                     │
│ Total Portfolio: 7.15 ETH           │
└─────────────────────────────────────┘
```

---

## SIDEBAR (Persistent)

### Wallet & Activity
```
┌─────────────────────────────────────┐
│ Wallet: 0x1234...5678               │
│ Balance: 15.2 ETH                   │
│                                     │
│ Liquid Notes: 3 NFTs                │
│ Fee Discount: 0.05%                 │
│                                     │
│ Recent Activity:                    │
│ • Pool Created (2h ago)             │
│ • NFT Swapped (1d ago)              │
│ • Vault Deposit (3d ago)            │
└─────────────────────────────────────┘
```

---

## MOBILE RESPONSIVE CONSIDERATIONS

### Tab Navigation (Mobile)
```
[Pools] [Vaults]
[Market] [Swap]
```

### Pool Creation (Mobile)
- Stack form fields vertically
- Use bottom sheet for price suggestions
- Swipe gestures for pool management

### Marketplace (Mobile)
- Grid becomes 2-column
- Bottom navigation for filters
- Pull-to-refresh for listings

---

## KEY UX PRINCIPLES

1. **Progressive Disclosure**: Simple mode first, advanced options hidden
2. **Smart Defaults**: Auto-suggest prices based on market data
3. **Clear Value Props**: Show APY, fees, and risk levels upfront
4. **One-Click Actions**: Minimize steps for common operations
5. **Visual Feedback**: Loading states, success animations, error handling
6. **Liquid Notes Integration**: Subtle but clear fee routing transparency 