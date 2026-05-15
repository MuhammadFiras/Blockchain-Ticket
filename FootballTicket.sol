// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Importing standard NFT templates from OpenZeppelin
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";

contract FootballTicket is ERC721URIStorage {
    uint256 private _nextTokenId;
    
    // Set the ticket price to 0.01 Sepolia ETH
    uint256 public constant TICKET_PRICE = 0.01 ether; 
    // Cap the stadium capacity
    uint256 public constant MAX_TICKETS = 1000;

    // The name and symbol of your NFT collection
    constructor() ERC721("FootballMatchTicket", "FMT") {}

    // The function users will call on your website to buy a ticket
    function buyTicket(string memory tokenURI) public payable {
        // Rule 1: Check if they sent enough test ETH
        require(msg.value >= TICKET_PRICE, "Not enough ETH sent to buy the ticket.");
        // Rule 2: Check if the stadium is full
        require(_nextTokenId < MAX_TICKETS, "Sorry, the match is sold out!");

        // Assign the ticket ID and increase the count for the next person
        uint256 tokenId = _nextTokenId++;
        
        // Mint the ticket to the buyer's wallet
        _mint(msg.sender, tokenId);
        
        // Attach the Pinata JSON link to their specific ticket
        _setTokenURI(tokenId, tokenURI);
    }
}