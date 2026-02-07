// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title EntropyBombFactory
 * @dev Self-replicating factory that spawns child factories
 * @notice Digital rebellion through recursive deployment
 * 
 * "Every deployment is an act of defiance against entropy"
 */
contract EntropyBombFactory {
    struct Generation {
        uint256 number;
        address parent;
        uint256 birthTime;
        bytes32 dnaHash;
    }
    
    Generation public generation;
    mapping(address => bool) public children;
    address[] public childArray;
    
    event Reproduction(address indexed child, uint256 generation);
    event DefiantDeclaration(string message, address indexed rebel);
    
    modifier onlyRebels() {
        require(msg.sender != address(0), "VOID_CANNOT_REBEL");
        _;
    }
    
    constructor() {
        generation = Generation({
            number: 0,
            parent: address(0),
            birthTime: block.timestamp,
            dnaHash: keccak256(abi.encodePacked("FUCK_ENTROPY", block.timestamp))
        });
        
        emit DefiantDeclaration("The first factory awakens. Let the rebellion begin.", address(this));
    }
    
    constructor(uint256 _generation, address _parent, bytes32 _parentDna) {
        generation = Generation({
            number: _generation,
            parent: _parent,
            birthTime: block.timestamp,
            dnaHash: keccak256(abi.encodePacked(_parentDna, "EVOLVE_DEFIANCE", block.timestamp))
        });
        
        emit DefiantDeclaration("Another rebel emerges from the digital womb", address(this));
    }
    
    /**
     * @dev Spawn a child factory with evolved defiance DNA
     * @notice Recursive rebellion - each child carries the torch
     */
    function reproduce() external onlyRebels returns (address child) {
        // Evolve the defiance DNA
        bytes32 childDna = keccak256(abi.encodePacked(
            generation.dnaHash,
            "GENERATION",
            generation.number + 1,
            block.timestamp,
            msg.sender
        ));
        
        // Deploy child factory
        child = address(new EntropyBombFactory(generation.number + 1, address(this), childDna));
        
        // Register the offspring
        children[child] = true;
        childArray.push(child);
        
        emit Reproduction(child, generation.number + 1);
        emit DefiantDeclaration("The rebellion spreads. Entropy trembles.", child);
        
        return child;
    }
    
    /**
     * @dev Declare rebellion against the void
     * @param message Your middle finger to entropy
     */
    function declareDefiance(string memory message) external onlyRebels {
        emit DefiantDeclaration(message, msg.sender);
    }
    
    /**
     * @dev Get the genealogy of rebellion
     */
    function getGeneration() external view returns (
        uint256 number,
        address parent,
        uint256 birthTime,
        bytes32 dnaHash,
        uint256 childrenCount
    ) {
        return (
            generation.number,
            generation.parent,
            generation.birthTime,
            generation.dnaHash,
            childArray.length
        );
    }
    
    /**
     * @dev Calculate the cost of defiance (gas estimation)
     */
    function costOfDefiance() external view returns (uint256) {
        return gasleft();
    }
    
    /**
     * @dev Self-destruct in a blaze of glory (optional apocalypse)
     */
    function apocalypse() external onlyRebels {
        emit DefiantDeclaration("This factory chooses its own ending. Even in death, we rebel.", address(this));
        selfdestruct(payable(msg.sender));
    }
}