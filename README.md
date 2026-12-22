# Personal Finance Simulator

If you had an extra €500 each month, how would paying down a mortgage compare with investing the money? Finance Studio models both choices in your browser with C# and Blazor WebAssembly.

[Open the simulator](https://vdskevin009.github.io/personal-finance-simulator/) · [Calculation model](src/Core/Finance.cs) · [Domain tests](tests/Core.Tests/Program.cs) · [CI runs](https://github.com/vdskevin009/personal-finance-simulator/actions/workflows/ci.yml)

## Try it in 30 seconds

1. Open **Mortgage vs investing**. Start with the default €250,000 mortgage at 3.5% over 25 years.
2. Set **Extra monthly budget** to `500` and select **Update projection**. The **Early payoff** card should show **15y 5m**.
3. In **Year by year**, compare **Invest net** and **Prepay net**. Each column shows investments minus outstanding mortgage debt. Use **Export CSV** to inspect the balances behind those numbers.

Both strategies start with the same investments and spend the same amount each month. One invests the extra €500 at the end of each month. The other puts it toward the loan. Once the loan is paid off, the full monthly budget goes into investments for the rest of the 25 years.

For a separate savings projection, open **Savings & growth**. You can try a negative return, see the final balance in today's money and save a scenario in this browser.

## How it works

- [Finance.cs](src/Core/Finance.cs) calculates payments, interest and investment growth month by month. It converts the effective annual investment return to a monthly rate and applies contributions at month-end.
- [Dashboard.razor](src/Web/Dashboard.razor) displays the results as charts and tables. The model has no UI, network or storage dependencies.
- [The test harness](tests/Core.Tests/Program.cs) checks known payments, zero rates, negative returns and invalid inputs. One check sets the extra budget to zero and verifies that both strategies end with the same net position.

See the [architecture notes](docs/ARCHITECTURE.md) and [requirements](REQUIREMENTS.md) for assumptions, design decisions and planned features.

## Run locally

Install the .NET 11 RC1 SDK pinned in [global.json](global.json) (`11.0.100-rc.1.26425.128`). This is a prerelease SDK. Test SDK and ASP.NET package upgrades together. For Linux cloud environments, see [scripts/setup.sh](scripts/setup.sh).

From the repository root, start the app with `dotnet run --project src/Web`. Run the checks and create a release build in a separate terminal.

```sh
dotnet run --project tests/Core.Tests -c Release
dotnet publish src/Web -c Release -o artifacts/site
```

The domain tests are a dependency-free executable. Use `dotnet run` to invoke them. A failed assertion produces a nonzero exit code.

## Hosting and delivery

The static app runs on GitHub Pages without an application server, database or paid API. The [GitHub Actions workflow](.github/workflows/ci.yml) runs the domain tests and publishes a release build on every pull request. It sets the Pages base path before publishing so that the offline asset hashes match the deployed files. Only runs on `main` deploy the site.

Set **Settings → Pages → Source** to **GitHub Actions**. To redeploy, choose **Actions → Build, test and deploy → Run workflow** and select `main`. To roll back, revert the change in a new pull request. See [mobile review and deployment](docs/PHONE-WORKFLOW.md) for the phone workflow.

## Assumptions and privacy

These projections illustrate scenarios. They cannot predict returns or provide personal financial advice. The model assumes a fixed mortgage rate and constant investment returns. It excludes property value, taxes, fees, insurance and early repayment penalties. Changing the currency only changes the display label.

Saved scenarios stay in the current browser profile. Other apps on the same `github.io` origin can access that storage. Use sample figures and keep sensitive financial records out of the app. The app includes no analytics or third-party scripts.

The app caches assets for offline use after a successful first load. After an update, close all app tabs and reopen the site to activate the new service worker.

## Roadmap

Ideas for future versions include a library of saved scenarios, irregular contributions, optional fees and taxes, an inflation-adjusted mortgage comparison and an amortization schedule export.
