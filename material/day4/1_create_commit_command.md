Commit and Push Workflow
Run git status and git diff to review changes

Analyze changes and create a Conventional Commits formatted message (use $ARGUMENTS if provided)

Stage changes with git add .

Show me the commit message and wait for my confirmation

After confirmation:

Run git pull --rebase origin $(git branch --show-current) to sync with remote
Run git commit -m "your-message"
Run git push origin $(git branch --show-current)
Show me the final result with commit hash and push confirmation

Generate the complete schema.cds file with proper syntax, indentation, and SAP CAP best practices. If there are merge conflicts during pull, STOP and ask me how to proceed.