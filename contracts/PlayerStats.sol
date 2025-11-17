// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract PlayerStats {
    uint256 public score;       // player score
    uint8   public level;       // level progress
    bool    public isAlive;     // alive or not
    string  public playerId;    // player name or ID

    // Set initial values on deploy
    constructor(string memory _playerId) {
        playerId = _playerId;
        score = 0;
        level = 1;
        isAlive = true;
    }

    // Update functions
    function addScore(uint256 points) public {
        score += points;
    }

    function setPlayerId(string memory newId) public {
        playerId = newId;
    }

    function setLevel(uint8 newLevel) public {
        level = newLevel;
    }

    function setAlive(bool aliveStatus) public {
        isAlive = aliveStatus;
    }

    // Returns all data together
    function getPlayerStats() public view returns (string memory, uint256, uint8, bool)
    {
        return (playerId, score, level, isAlive);
    }
}