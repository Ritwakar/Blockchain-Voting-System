// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract Contest{
	
	struct Contestant{
		uint id;
		string name;
		uint voteCount;
		string party;
		uint age;
		string qualification;
	}

	struct Voter{
		bool hasVoted;
		uint vote;
		bool isRegistered;
	}

	address admin;
	mapping(uint => Contestant) public contestants; 
   // mapping(address => bool) public voters;
    mapping(address => Voter) public voters;
	uint public contestantsCount;
	// uint public counter;
	enum PHASE{reg, voting , done}
	PHASE public state;

	modifier onlyAdmin(){
		require(msg.sender==admin);
		_;
	}
	
	modifier validState(PHASE x){
	    require(state==x);
	    _;
	}

	constructor(){
		admin=msg.sender;
        state=PHASE.reg;
		// counter = 0;

	}

    function changeState(PHASE x) onlyAdmin public{
		require(x > state);
        state = x;
    }

	function addContestant(string memory _name , string memory _party , uint _age , string memory _qualification) public onlyAdmin validState(PHASE.reg){
		contestantsCount++;
		contestants[contestantsCount]=Contestant(contestantsCount,_name,0,_party,_age,_qualification);
	}

	function voterRegisteration(address user) public onlyAdmin validState(PHASE.reg){
		voters[user].isRegistered=true;
	}

	function vote(uint candidateId) public {
	    // Make sure voter hasn't voted before
	    require(!voters[msg.sender].hasVoted, "Has already voted.");
	    
	    // Make sure candidate ID is valid
	    require(candidateId > 0 && candidateId <= contestantsCount, "Invalid candidate ID");
	    
	    // Record that voter has voted
	    voters[msg.sender].hasVoted = true;
	    voters[msg.sender].vote = candidateId;
	    
	    // Update candidate vote Count
	    contestants[candidateId].voteCount++;
	}
}