// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/access/AccessControl.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract HypeEVMFeeCollector is AccessControl, ReentrancyGuard {
    bytes32 public constant OPERATOR_ROLE = keccak256("OPERATOR_ROLE");
    bytes32 public constant ADMIN_ROLE = keccak256("ADMIN_ROLE");
    
    // Fee distribution percentages (basis points: 10000 = 100%)
    uint256 public constant LIQUIDITY_PROVIDER_SHARE = 6000; // 60%
    uint256 public constant HYPE_EVM_TREASURY_SHARE = 2500; // 25%
    uint256 public constant COMMUNITY_REWARDS_SHARE = 1500; // 15%
    
    address public hypeEVMTreasury;
    address public communityRewardsPool;
    address public integrationContract;
    
    mapping(address => uint256) public collectedFees;
    mapping(address => uint256) public distributedFees;
    
    event FeesCollected(address indexed token, uint256 amount);
    event FeesDistributed(address indexed token, uint256 liquidityShare, uint256 treasuryShare, uint256 rewardsShare);
    event TreasuryUpdated(address indexed oldTreasury, address indexed newTreasury);
    event RewardsPoolUpdated(address indexed oldPool, address indexed newPool);
    
    modifier onlyAuthorized() {
        require(
            hasRole(OPERATOR_ROLE, msg.sender) || 
            hasRole(ADMIN_ROLE, msg.sender) || 
            msg.sender == integrationContract,
            "Not authorized"
        );
        _;
    }
    
    modifier onlyRole(bytes32 role) {
        require(hasRole(role, msg.sender), "AccessControl: sender doesn't have role");
        _;
    }
    
    constructor(address _hypeEVMTreasury, address _communityRewardsPool) {
        hypeEVMTreasury = _hypeEVMTreasury;
        communityRewardsPool = _communityRewardsPool;
        
        _grantRole(DEFAULT_ADMIN_ROLE, msg.sender);
        _grantRole(ADMIN_ROLE, msg.sender);
        _grantRole(OPERATOR_ROLE, msg.sender);
    }
    
    function collectFees(address _token, uint256 _amount) external onlyAuthorized {
        require(_amount > 0, "Amount must be greater than 0");
        require(_token != address(0), "Invalid token address");
        
        // Transfer tokens from sender to this contract
        IERC20(_token).transferFrom(msg.sender, address(this), _amount);
        
        // Update collected fees
        collectedFees[_token] += _amount;
        
        emit FeesCollected(_token, _amount);
    }
    
    function distributeFees(address _token) external onlyRole(OPERATOR_ROLE) {
        uint256 totalCollected = collectedFees[_token];
        uint256 totalDistributed = distributedFees[_token];
        uint256 availableAmount = totalCollected - totalDistributed;
        
        require(availableAmount > 0, "No fees to distribute");
        
        // Calculate distribution amounts
        uint256 liquidityShare = (availableAmount * LIQUIDITY_PROVIDER_SHARE) / 10000;
        uint256 treasuryShare = (availableAmount * HYPE_EVM_TREASURY_SHARE) / 10000;
        uint256 rewardsShare = (availableAmount * COMMUNITY_REWARDS_SHARE) / 10000;
        
        // Distribute to liquidity providers (this would need more complex logic)
        // For now, we'll send to a designated address
        if (liquidityShare > 0) {
            // This would integrate with a liquidity provider reward system
        }
        
        // Distribute to HypeEVM treasury
        if (treasuryShare > 0 && hypeEVMTreasury != address(0)) {
            IERC20(_token).transfer(hypeEVMTreasury, treasuryShare);
        }
        
        // Distribute to community rewards pool
        if (rewardsShare > 0 && communityRewardsPool != address(0)) {
            IERC20(_token).transfer(communityRewardsPool, rewardsShare);
        }
        
        // Update distributed fees
        distributedFees[_token] += availableAmount;
        
        emit FeesDistributed(_token, liquidityShare, treasuryShare, rewardsShare);
    }
    
    function setIntegrationContract(address _integrationContract) external onlyRole(ADMIN_ROLE) {
        integrationContract = _integrationContract;
    }
    
    function setHypeEVMTreasury(address _newTreasury) external onlyRole(ADMIN_ROLE) {
        require(_newTreasury != address(0), "Invalid treasury address");
        address oldTreasury = hypeEVMTreasury;
        hypeEVMTreasury = _newTreasury;
        emit TreasuryUpdated(oldTreasury, _newTreasury);
    }
    
    function setCommunityRewardsPool(address _newPool) external onlyRole(ADMIN_ROLE) {
        require(_newPool != address(0), "Invalid rewards pool address");
        address oldPool = communityRewardsPool;
        communityRewardsPool = _newPool;
        emit RewardsPoolUpdated(oldPool, _newPool);
    }
    
    function getCollectedFees(address _token) external view returns (uint256) {
        return collectedFees[_token];
    }
    
    function getDistributedFees(address _token) external view returns (uint256) {
        return distributedFees[_token];
    }
    
    function getAvailableFees(address _token) external view returns (uint256) {
        return collectedFees[_token] - distributedFees[_token];
    }
    
    function getDistributionPercentages() external pure returns (
        uint256 liquidityShare,
        uint256 treasuryShare,
        uint256 rewardsShare
    ) {
        return (LIQUIDITY_PROVIDER_SHARE, HYPE_EVM_TREASURY_SHARE, COMMUNITY_REWARDS_SHARE);
    }
    
    // Emergency functions
    function emergencyWithdraw(address _token, uint256 _amount) external onlyRole(ADMIN_ROLE) {
        require(_amount > 0, "Amount must be greater than 0");
        
        if (_token == address(0)) {
            payable(msg.sender).transfer(_amount);
        } else {
            IERC20(_token).transfer(msg.sender, _amount);
        }
    }
    
    function emergencyWithdrawAll(address _token) external onlyRole(ADMIN_ROLE) {
        uint256 balance;
        
        if (_token == address(0)) {
            balance = address(this).balance;
            if (balance > 0) {
                payable(msg.sender).transfer(balance);
            }
        } else {
            balance = IERC20(_token).balanceOf(address(this));
            if (balance > 0) {
                IERC20(_token).transfer(msg.sender, balance);
            }
        }
    }
    
    receive() external payable {}
}
