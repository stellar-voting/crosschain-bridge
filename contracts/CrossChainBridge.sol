// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/security/ReentrancyGuard.sol";

/// @title Cross-Chain Bridge
/// @notice Trust-minimized cross-chain bridge with relayer network
contract CrossChainBridge is ReentrancyGuard {
    IERC20 public token;
    uint256 public currentChainId;
    bool public paused;
    mapping(address => bool) public relayers;
    mapping(bytes32 => bool) public processedMessages;
    uint256 public relayerThreshold;
    mapping(bytes32 => uint256) public confirmations;

    struct BridgeMessage {
        address sender; address recipient; uint256 amount;
        uint256 sourceChainId; uint256 targetChainId; uint256 nonce;
    }

    event Bridged(bytes32 indexed messageId, address indexed sender, address recipient, uint256 amount, uint256 targetChain);
    event Relayed(bytes32 indexed messageId, address recipient, uint256 amount, uint256 sourceChain);

    modifier onlyRelayer() { require(relayers[msg.sender], "Not relayer"); _; }
    modifier notPaused() { require(!paused, "Bridge paused"); _; }

    constructor(address _token, uint256 _chainId, uint256 _threshold) {
        token = IERC20(_token);
        currentChainId = _chainId;
        relayerThreshold = _threshold;
    }

    function bridge(address recipient, uint256 amount, uint256 targetChain) external nonReentrant notPaused {
        require(amount > 0, "Zero amount");
        token.transferFrom(msg.sender, address(this), amount);
        BridgeMessage memory msg_ = BridgeMessage(msg.sender, recipient, amount, currentChainId, targetChain, block.timestamp);
        bytes32 messageId = keccak256(abi.encode(msg_));
        emit Bridged(messageId, msg.sender, recipient, amount, targetChain);
    }

    function relayMessage(BridgeMessage memory msg_) external onlyRelayer notPaused {
        require(msg_.targetChainId == currentChainId, "Wrong target chain");
        bytes32 messageId = keccak256(abi.encode(msg_));
        require(!processedMessages[messageId], "Already processed");
        confirmations[messageId]++;
        if (confirmations[messageId] >= relayerThreshold) {
            processedMessages[messageId] = true;
            token.transfer(msg_.recipient, msg_.amount);
            emit Relayed(messageId, msg_.recipient, msg_.amount, msg_.sourceChainId);
        }
    }

    function setPaused(bool _paused) external { paused = _paused; }
    function setRelayer(address relayer, bool status) external { relayers[relayer] = status; }
}
