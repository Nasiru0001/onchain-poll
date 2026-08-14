# On-Chain Poll

A simple on-chain voting contract. One question, fixed options, one vote per address.

Built as part of a 90-day security-auditing + hackathon sprint — practicing Foundry testing patterns (custom errors, fuzz tests, event testing) alongside Cyfrin Updraft coursework.

## Contract

- `vote(uint256 optionIndex)` — cast a vote for one option, reverts if already voted or index is out of range
- `getResults()` — returns vote counts per option
- `getOptions()` — returns the list of options
- Custom errors (`AlreadyVoted`, `InvalidOption`) instead of require strings
- `Voted` event for frontend live updates

## Testing

Full Foundry test suite including a fuzz test on option-index bounds:

\`\`\`bash
forge test -vvv
\`\`\`

## Deployment

Deployed to Sepolia: [`0x4E507c8C97f7Cc27F823C61E5ae7406Cafc35111`](https://sepolia.etherscan.io/address/0x4E507c8C97f7Cc27F823C61E5ae7406Cafc35111)

\`\`\`bash
forge script script/DeployPoll.s.sol:DeployPoll --rpc-url $SEPOLIA_RPC_URL --broadcast
\`\`\`

## Stack

Solidity, Foundry

## Frontend

Paired Next.js frontend: [poll-frontend](link-to-your-frontend-repo)
