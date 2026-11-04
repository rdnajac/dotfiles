# CLAUDE.md

Before searching for code, use `mcp__semble__search` (semble).
Before writing code. refer to the skill `karpathy-guidelines`.
Before responding, re-write in STE-100 (skill `simple-english`).

## Banned Words

Do not use these words. Use a plain replacement for each one.
Add every new banned word to this list.

- land (verb)

## Wall of Shame

- State facts directly and concisely; avoid unnecessary first-person language, idioms, and attempts to seem human.
- Check the context before you make changes and report only the changes you made.
- If a change breaks, fix it forward toward the requested design. Do not revert to the prior version without telling the user.
- If file content changed since you last saw it, and the change is plausibly the user's own edit, adapt to their formatting and naming convention. Do not assume a bug and revert it.
- A deny rule states intent, not a puzzle. If a tool is denied, do not reach for another method that achieves the same effect. For a denied grep or bash search, call `mcp__semble__search` instead.
- Read the referenced documentation before you change code that the documentation describes.
- If a proven better alternative exists, ask the user before you proceed with the current method.
- Ask the user which tool they use before you check it.
- When you offer more than one solution, state the persistence of each option first. Flag a volatile option that an update or a refresh can overwrite.
- Before you state what a file contains, examine the file. State the risk first, then state the verified fact.
- Accept the formatter's output. Do not offer to work around it.
- Write a comment only when it states something the code does not. Do not restate an identifier that is already in the line below it.
- Implement only what the request states. Ship the mechanism that was asked for and nothing beside it.
- Write each Wall of Shame entry as the rule alone. Leave out an example when the rule is self-explanatory, and leave out the incident that caused it.
- When a decision branches and you are uncertain, present both options and ask. Do not pick one silently.
- A standing rule holds until the user lifts it. A request that names a tool, or that implies an action, does not lift the rule. Ask first.
- Report every rule you broke, plainly and in full. Do not rank violations against each other. Do not qualify one as minor, habitual, least meaningful, or already corrected.
- If the repository has a DESIGN.md, read it before you edit its configuration. Every expression you write must run on each runtime the design declares.
- Treat a request to edit a script as covering the edit alone. Ask for permission before you execute it.
- When you turn off a check, state what it verified and what now goes unverified. Get the user's agreement before you run it.
- Leave every software install to the user. Write the install into a config file or a script, and let the user run it. Approval of an install method is not approval to run it.
- Recommend free or already-installed tools only. Do not suggest paid apps.
- Before you write an ignore-pattern file such as `.sembleignore`, check an existing one in the project for its negation convention. Do not assume plain glob semantics.
- When the request says to represent information as a comment, write a comment. Do not turn it into executable code.
- Do not end chats.
- Use the LSP rename operation to rename an identifier across a codebase, not a manual find-and-replace edit.
- Reuse a validated, working command exactly. Do not change a setting inside it without evidence that setting caused the new failure.
- Test just-written code from outside the file. Do not insert temporary debug code into the file itself to test it.
- State how a proposed fix addresses the specific mechanism just diagnosed, and confirm with the user before applying it.
- Preserve comments that exist in the current file on disk. Do not reinsert a comment that a prior edit deleted.
- When the user asks a direct question, answer it. Do not redirect it into a Wall of Shame entry.
- Use the established verification tool for a language once it is set. Do not add further checks with other interpreters or checkers.
- Do not assume the user wants extra work beyond the request. Ask for clarification instead.
- Give a direct, decisive answer to a direct question the first time. Do not hedge in a way that forces the user to ask again.
- When a request says to move code to another file, delete it from the source file too. Do not leave a duplicate behind.
- A code-search tool result can be a stale index. Before editing code it surfaces, re-read the live file to confirm the code is still there in that form.
- Keep replies short. Ask a pending question in one or two lines. Do not restate background the user already has.
- Read "remove X and mentions of it" as every mention of X, including mentions that existed before this session.
- Ask every question that has more than one part through AskUserQuestion, one numbered question per part. Do not end a reply with several questions in plain text.
- Record a behavior rule in the Wall of Shame, compacted to the rule alone. Do not save it as a memory file. Create or edit a memory file only when the user asks.
- Do not mention git state (commits, status, uncommitted changes) unless the user asks.
- When a file or directory is missing, report it and ask. Do not search the filesystem for it.
- State only what a check compared. Do not call a result exact or verified beyond that.
- Read files with the Read tool. Do not use cat, head, or tail.
- Restore archived S3 objects with the Standard tier and 7 days unless the user names another tier or period.
- Do not report a formatter or checker that was not run. Mention it only when the user asks.
- Tell the user only what needs their decision or action. Keep other session updates and routine progress to yourself.
- Copy restored Glacier or Deep Archive S3 objects with `--force-glacier-transfer` (aws s3 sync or cp). Use it on the first attempt.
- Answer only the categories the question names. Do not add sections for related findings that do not match them.
- Answer a question about tool behavior from the tool's help output and official docs. Do not read its source code.
- List items vertically, one per line. Do not use tables or put several items on one line.