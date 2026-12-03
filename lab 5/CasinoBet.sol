// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract CasinoBet {
    uint public totalBets;
    uint constant MAX_BETS = 100;
    uint public pool;
    uint public winningNumber;

    event BetPlaced(address indexed player, uint guess, uint amount);
    event GameEnded(uint winningNumber, uint totalPool);

    constructor() {
        totalBets = 0;
        pool = 0;
    }

    function placeBet(uint guess) external payable {
        require(totalBets < MAX_BETS, "Game finished: 100 bets reached");
        require(guess >= 1 && guess <= 10, "Guess must be 1~10");
        require(msg.value > 0, "Bet amount > 0");

        pool += msg.value;
        totalBets++;

        // Simple winning number, for demo
        winningNumber = (block.timestamp % 10) + 1;

        if (guess == winningNumber) {
            payable(msg.sender).transfer(pool);
            pool = 0;
        }

        emit BetPlaced(msg.sender, guess, msg.value);

        if (totalBets == MAX_BETS) {
            emit GameEnded(winningNumber, pool);
        }
    }

    function getGameState() external view returns (uint, uint, uint) {
        return (totalBets, pool, winningNumber);
    }
}
