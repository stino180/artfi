// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/access/AccessControl.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import "@openzeppelin/contracts/token/ERC721/IERC721.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract HypeEVMIntegration is AccessControl, ReentrancyGuard {
    bytes32 public constant OPERATOR_ROLE = keccak256("OPERATOR_ROLE");
    bytes32 public constant ADMIN_ROLE = keccak256("ADMIN_ROLE");
    
    // HypeEVM specific features
    uint256 public constant HYPE_EVM_FEE = 25; // 0.25% fee
    uint256 public constant LIQUIDITY_REWARD_RATE = 50; // 0.5% reward rate
    uint256 public constant BRIDGE_FEE = 100; // 1% bridge fee
    
    address public factory;
    address public router;
    address public feeCollector;
    
    mapping(uint256 => bool) public supportedChains;
    mapping(address => uint256) public userLiquidityPoints;
    mapping(address => uint256) public totalLiquidityPoints;
    
    event PoolCreated(address indexed pair, address indexed nft, uint256 fee);
    event LiquidityAdded(address indexed user, address indexed pair, uint256 amount);
    event BridgeInitiated(address indexed user, uint256 targetChainId, uint256 amount);
    event FeesCollected(address indexed pair, uint256 amount);
    
    modifier onlySupportedChain(uint256 _chainId) {
        require(supportedChains[_chainId], "Chain not supported");
        _;
    }
    
    modifier onlyRole(bytes32 role) {
        require(hasRole(role, msg.sender), "AccessControl: sender doesn't have role");
        _;
    }
    
    constructor(address _factory, address _router) {
        factory = _factory;
        router = _router;
        _grantRole(DEFAULT_ADMIN_ROLE, msg.sender);
        _grantRole(ADMIN_ROLE, msg.sender);
        _grantRole(OPERATOR_ROLE, msg.sender);
        
        // Initialize supported chains (example)
        supportedChains[1] = true;   // Ethereum
        supportedChains[137] = true; // Polygon
        supportedChains[42161] = true; // Arbitrum
        supportedChains[8453] = true; // Base
        supportedChains[10] = true;  // Optimism
    }
    
    function createPool(
        address _nft,
        address _bondingCurve,
        address _assetRecipient,
        uint256 _delta,
        uint256 _fee,
        uint256 _spotPrice,
        uint256 _initialNFTIDs,
        uint256 _initialTokenBalance
    ) external payable returns (address pair) {
        // HypeEVM specific logic for pool creation
        require(_fee >= HYPE_EVM_FEE, "Fee too low for HypeEVM");
        
        // Call factory to create pool
        // This would integrate with the actual Sudoswap factory
        // For now, we'll emit an event
        emit PoolCreated(address(0), _nft, _fee);
        
        return address(0); // Placeholder
    }
    
    function addLiquidity(
        address _pair,
        uint256[] calldata _nftIds,
        uint256 _minExpectedTokenOutput,
        uint256 _tokenOutput
    ) external nonReentrant {
        // HypeEVM liquidity rewards
        uint256 liquidityPoints = _nftIds.length * 100; // 100 points per NFT
        userLiquidityPoints[msg.sender] += liquidityPoints;
        totalLiquidityPoints[_pair] += liquidityPoints;
        
        emit LiquidityAdded(msg.sender, _pair, _nftIds.length);
    }
    
    function initiateBridge(
        uint256 _targetChainId,
        uint256 _amount
    ) external onlySupportedChain(_targetChainId) {
        require(_amount > 0, "Amount must be greater than 0");
        
        // HypeEVM bridge logic
        uint256 bridgeFeeAmount = (_amount * BRIDGE_FEE) / 10000;
        uint256 bridgeAmount = _amount - bridgeFeeAmount;
        
        // Transfer bridge fee to fee collector
        if (feeCollector != address(0)) {
            // Transfer logic would go here
        }
        
        emit BridgeInitiated(msg.sender, _targetChainId, bridgeAmount);
    }
    
    function collectFees(address _pair) external onlyRole(OPERATOR_ROLE) {
        // Collect HypeEVM specific fees
        uint256 feeAmount = 0; // Calculate actual fee amount
        
        if (feeCollector != address(0)) {
            // Transfer fees to collector
        }
        
        emit FeesCollected(_pair, feeAmount);
    }
    
    function setFeeCollector(address _feeCollector) external onlyRole(ADMIN_ROLE) {
        feeCollector = _feeCollector;
    }
    
    function addSupportedChain(uint256 _chainId) external onlyRole(ADMIN_ROLE) {
        supportedChains[_chainId] = true;
    }
    
    function removeSupportedChain(uint256 _chainId) external onlyRole(ADMIN_ROLE) {
        supportedChains[_chainId] = false;
    }
    
    function getUserLiquidityPoints(address _user) external view returns (uint256) {
        return userLiquidityPoints[_user];
    }
    
    function getTotalLiquidityPoints(address _pair) external view returns (uint256) {
        return totalLiquidityPoints[_pair];
    }
    
    function calculateHypeEVMFee(uint256 _amount) external pure returns (uint256) {
        return (_amount * HYPE_EVM_FEE) / 10000;
    }
    
    function calculateLiquidityReward(uint256 _amount) external pure returns (uint256) {
        return (_amount * LIQUIDITY_REWARD_RATE) / 10000;
    }
    
    // Emergency functions
    function emergencyWithdraw(address _token, uint256 _amount) external onlyRole(ADMIN_ROLE) {
        if (_token == address(0)) {
            payable(msg.sender).transfer(_amount);
        } else {
            IERC20(_token).transfer(msg.sender, _amount);
        }
    }
    
    receive() external payable {}
}
