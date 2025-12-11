
## Automated Coding Agent
Repo: PXP200/pxp-autocode-agent

Installs opencode and dependencies onto a mini in the lag. It configures it for Anthropic, OpenAI and local Ollama as well as a dedicated Trello board.

Uses a Trello board to get its tasks from. It will take cards from the pull queue, move them to WIP, work on them, move them to peer review when done. It will update the comments with notes describing what it did and how long it took.

Cards are pulled in priority of High, Medium and Low. If there are no priority labels on a card, it will pull cards in order from the top.

### Commands
The coding agent has access to our custom commands. They will show up in the logs and Trello comments and "Agent".  Based on the prompts that are in the Marketplace.
- start-new-rails-api
- create-readme


## Code Library
Repo: PXP200/pxp-code-library

Curated and carefully maintained code sample for features we have developed over the years. Used by code agents to build with existing code base.



## Marketplace
Critical tooling for code agents to reduce token use and ensure quality and consistent output. Used by code agent for commands to handle project management


## RAG (Knowledge base)
Vectorized knowledge base of business documentation, SOP, procedures, server admin, code snippets.


## Proposal agent
Reviews RFPs and generates proposal documents


## Automated Marketing Agent
Generates content for all channels


## Automated DevOps Agent


## Automated SecOps Agent


