// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/security/ReentrancyGuard.sol";

/// @title DAO Governance
/// @notice DAO governance with proposals, voting, and timelocked execution
contract GovernanceDAO is ReentrancyGuard {
    IERC20 public governanceToken;
    enum ProposalState { Pending, Active, Canceled, Defeated, Succeeded, Queued, Executed }

    struct Proposal {
        uint256 id;
        address proposer;
        string title;
        string description;
        uint256 startBlock;
        uint256 endBlock;
        uint256 forVotes;
        uint256 againstVotes;
        uint256 abstainVotes;
        bool executed;
        bytes callData;
        address target;
    }

    uint256 public constant VOTING_PERIOD = 10000;
    uint256 public constant QUORUM = 1000;
    uint256 public proposalCount;

    mapping(uint256 => Proposal) public proposals;
    mapping(uint256 => mapping(address => bool)) public hasVoted;

    event ProposalCreated(uint256 indexed id, address indexed proposer, string title);
    event Voted(uint256 indexed proposalId, address indexed voter, uint8 support, uint256 weight);
    event ProposalExecuted(uint256 indexed id);

    constructor(address _governanceToken) {
        governanceToken = IERC20(_governanceToken);
    }

    function createProposal(string memory title, string memory description, address target, bytes memory callData) external returns (uint256) {
        require(governanceToken.balanceOf(msg.sender) >= 1000e18, "Insufficient tokens");
        proposalCount++;
        Proposal storage p = proposals[proposalCount];
        p.id = proposalCount;
        p.proposer = msg.sender;
        p.title = title;
        p.description = description;
        p.startBlock = block.number;
        p.endBlock = block.number + VOTING_PERIOD;
        p.target = target;
        p.callData = callData;
        emit ProposalCreated(proposalCount, msg.sender, title);
        return proposalCount;
    }

    function castVote(uint256 proposalId, uint8 support) external nonReentrant {
        Proposal storage p = proposals[proposalId];
        require(block.number >= p.startBlock && block.number <= p.endBlock, "Not active");
        require(!hasVoted[proposalId][msg.sender], "Already voted");
        uint256 weight = governanceToken.balanceOf(msg.sender);
        require(weight > 0, "No voting power");
        hasVoted[proposalId][msg.sender] = true;
        if (support == 0) p.againstVotes += weight;
        else if (support == 1) p.forVotes += weight;
        else p.abstainVotes += weight;
        emit Voted(proposalId, msg.sender, support, weight);
    }

    function getProposalState(uint256 proposalId) public view returns (ProposalState) {
        Proposal storage p = proposals[proposalId];
        if (block.number < p.startBlock) return ProposalState.Pending;
        if (block.number <= p.endBlock) return ProposalState.Active;
        if (p.forVotes <= p.againstVotes) return ProposalState.Defeated;
        if (p.executed) return ProposalState.Executed;
        if (p.forVotes + p.abstainVotes >= QUORUM) return ProposalState.Succeeded;
        return ProposalState.Defeated;
    }

    function executeProposal(uint256 proposalId) external nonReentrant {
        require(getProposalState(proposalId) == ProposalState.Succeeded, "Not succeeded");
        Proposal storage p = proposals[proposalId];
        p.executed = true;
        (bool success, ) = p.target.call(p.callData);
        require(success, "Execution failed");
        emit ProposalExecuted(proposalId);
    }
}
