// SPDX-License-Identifier: GPL
pragma solidity ^0.8.29;

contract LOTTERY {
    //declaring state variables
    address public manager;
    address payable[] public players;
    address payable public winner;

    //declaring a manager
    constructor() 
    {
        manager = msg.sender;
    }

    //add requirement for player
    function participants() public payable 
    {
        require(msg.value == 1 ether, "you are not sending enough ethers");
        players.push(payable(msg.sender));
    }

    //checking balance
    function getbalance() public view returns (uint256) 
    {
        require(manager == msg.sender, "not available");
        return address(this).balance;
    }

    //now we are going to generate a random no.
    function randomno() private view returns (uint256)
    {
        return uint256(sha256(abi.encodePacked(block.number, block.timestamp)));
    }

    //function to checkwinner
    function pickwinner() public 
    {
        require(msg.sender == manager, "you are bot the winner");
        require(players.length >= 3, "not enough players");
        uint256 r = randomno() % players.length;
        winner = players[r];
        winner.transfer(getbalance());
        players=new address payable[](0);
    }
    
    //to get address of participants
    function alladress() public view returns(address payable[] memory){
        return players;

        
    }
}
