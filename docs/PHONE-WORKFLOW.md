# Using and reviewing Finance Studio on a phone

## Open the simulator

Open [Finance Studio](https://vdskevin009.github.io/personal-finance-simulator/) in your browser. Bookmark it or choose **Add to Home Screen**. A saved scenario stays in that browser profile. It does not sync across devices. Use **Export CSV** to keep a copy of the projection.

## Set up a Codex cloud task

Contributors with repository access can prepare a change from their phone. Using the simulator itself requires no development setup.

1. Sign in to [Codex cloud](https://chatgpt.com/codex) in your mobile browser. Cloud access depends on your account. Installing the desktop app does not configure a cloud environment.
2. Connect GitHub and grant access to `vdskevin009/personal-finance-simulator`. If the repository is missing, check which repositories the connection can access. Never paste a personal access token into chat.
3. Create an environment for this repository. Set the setup script to `bash scripts/setup.sh`. Setup needs access to Microsoft downloads and NuGet for the SDK and dependency restore.
4. Include `$HOME/.dotnet` in `PATH` for task commands or use `$HOME/.dotnet/dotnet` directly. Select the environment when starting the task. Publishing the website does not configure the environment.

See the [Codex cloud guide](https://learn.chatgpt.com/docs/cloud) for setup details.

## Request a change

Replace the bracketed text in this example and submit it in the repository's cloud environment.

> Read AGENTS.md and REQUIREMENTS.md in vdskevin009/personal-finance-simulator. Implement [describe the change] on a feature branch. Preserve GitHub Pages hosting, existing browser data and mobile support. Run the domain tests and publish the release build. Open a pull request describing the behavior, checks and limitations. Leave the pull request open for review and avoid paid services.

## Review and deploy

1. Open the pull request in GitHub Mobile or a browser. Review the summary and changed files. Request revisions in the cloud task if needed.
2. Check **Build, test and deploy / build** on the latest commit. If it fails, inspect the failing job, correct the issue and wait for the new run.
3. Once the change is approved, a maintainer can select **Squash and merge** and confirm. Use the browser if the mobile app lacks that control.
4. In [Actions](https://github.com/vdskevin009/personal-finance-simulator/actions), check the run on `main`. Wait for the build and deployment jobs to succeed.
5. Open the simulator and verify the change. If an older version appears, close all simulator tabs and reopen the site.

## Redeploy or roll back

To redeploy the same code, select **Actions → Build, test and deploy → Run workflow** and choose `main`. To undo a change, open a revert pull request and use the same checks. Keep saved data and backups intact during recovery.

## Costs and privacy

This project uses public GitHub Pages and standard GitHub-hosted runners. Codex cloud uses your account's allowance. The project does not purchase credits or require paid infrastructure.

The source and site are public. Keep private records, secrets and tokens out of source files, issues, pull requests and AI prompts.
