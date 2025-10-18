pragma solidity ^0.8.0; 
 
contract Voting { 
    mapping(string => uint256) public votes; 
 
    mapping(address => bool) public hasVoted; 
 
    function vote(string memory _candidate) public { 
        require(!hasVoted[msg.sender], "Already voted!"); 
        votes[_candidate]++; 
        hasVoted[msg.sender] = true; 
    } 
 
    function getVotes(string memory _candidate) public view returns 
(uint256){ 
        return votes[_candidate]; 
    } 
}