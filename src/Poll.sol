// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Poll {
    string public question;
    string[] public options;

    event Voted(address voter, uint256 optionIndex);
    error AlreadyVoted();
    error InvalidOption();

    mapping(address => bool) public voted;
    mapping(uint256 => uint256) public votesPerOption;

    constructor(string memory _question, string[] memory _options) {
        require(_options.length >= 2, "Options must have at least 2 options");
        question = _question;
        options = _options;
    }

    function vote(uint256 optionIndex) public {
        if (voted[msg.sender]) revert AlreadyVoted();
        if (optionIndex >= options.length) revert InvalidOption();

        voted[msg.sender] = true;
        votesPerOption[optionIndex]++;

        emit Voted(msg.sender, optionIndex);
    }

    function getOptions() public view returns (string[] memory) {
        return options;
    }

    function getResults() public view returns (uint256[] memory) {
        uint256[] memory results = new uint256[](options.length);
        for (uint256 i = 0; i < options.length; i++) {
            results[i] = votesPerOption[i];
        }
        return results;
    }

    function optionsCount() public view returns (uint256) {
        return options.length;
    }
}
