// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Poll} from "../src/Poll.sol";
import {Test} from "forge-std/Test.sol";

contract PollTest is Test {
    Poll public poll;

    address alice = makeAddr("alice");
    address bob = makeAddr("bob");

    function setUp() public {
        string[] memory options = new string[](3);
        options[0] = "Solidity";
        options[1] = "Rust";
        options[2] = "C++";

        poll = new Poll("Which programming language do you prefer?", options);
    }

    function testConstructorSetsQuestionAndOptions() public view {
        assertEq(poll.question(), "Which programming language do you prefer?");
        assertEq(poll.getOptions().length, 3);
        assertEq(poll.getOptions()[0], "Solidity");
        assertEq(poll.getOptions()[1], "Rust");
        assertEq(poll.getOptions()[2], "C++");
    }

    function testUsersCanVote() public {
        vm.prank(alice);
        poll.vote(0);

        vm.prank(bob);
        poll.vote(1);

        assertTrue(poll.voted(alice));
        assertTrue(poll.voted(bob));
    }

    function testVoteIncrementsCorrectOption() public {
        vm.prank(alice);
        poll.vote(0);

        uint256[] memory results = poll.getResults();

        assertEq(results[0], 1);
        assertEq(results[1], 0);
        assertEq(results[2], 0);
    }

    function testRevertsWhenMultipleVotesFromSameAddress() public {
        vm.startPrank(alice);
        poll.vote(0);

        vm.expectRevert(Poll.AlreadyVoted.selector);
        poll.vote(1);
        vm.stopPrank();
    }

    function testRevertsWhenVotingWithInvalidOption() public {
        vm.startPrank(alice);
        vm.expectRevert(Poll.InvalidOption.selector);
        poll.vote(99);
        vm.stopPrank();
    }

    function testVoterMarksAsVoted() public {
        vm.prank(alice);
        poll.vote(0);

        assertTrue(poll.voted(alice));
    }

    function testEmitsVotedEvent() public {
        vm.expectEmit(true, true, false, false);
        emit Poll.Voted(alice, 1);

        vm.prank(alice);
        poll.vote(1);
    }

    function testFuzzRevertsOnInvalidOption(uint256 optionIndex) public {
        vm.assume(optionIndex >= 3); // out of bounds since we have 3 options

        vm.prank(alice);
        vm.expectRevert(Poll.InvalidOption.selector);
        poll.vote(optionIndex);
    }


}
