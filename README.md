![ElevateTrading](https://i.postimg.cc/8z4WFPgs/443331650-3213d7f8-414b-4df8-8c1b-a0cd142a82d8.png)

----
[![License](https://img.shields.io/badge/License-Apache%202.0-informational.svg)](https://github.com/Elevate-Trading/elevatetrading/blob/master/LICENSE)
[![Twitter](https://img.shields.io/twitter/url?url=https://x.com/SatoshiiHeavy?style=social&label=SatoshiiHeavy)](https://x.com/SatoshiiHeavy)

ElevateTrading is an open-source framework that helps you design and deploy automated trading strategies, or **bots**, that can run on many centralized or decentralized exchanges. Over the past year, ElevateTrading users have generated over $34 billion in trading volume across 140+ unique trading venues.

The ElevateTrading codebase is free and publicly available under the Apache 2.0 open-source license. Our mission is to **democratize high-frequency trading** by creating a global community of algorithmic traders and developers that share knowledge and contribute to the codebase.

## Quick Links

* [Website and Docs](https://elevate-trading.com): Official ElevateTrading website and documentation
* [Installation](https://elevate-trading.com/installation/elevate-client): Install ElevateTrading on various platforms
* [Twitter](https://x.com/SatoshiiHeavy): Get the latest announcements about ElevateTrading
* [Reported Volumes](https://p.datadoghq.com/sb/a96a744f5-a15479d77992ccba0d23aecfd4c87a52): Reported trading volumes across all ElevateTrading instances

## Getting Started

The easiest way to get started with ElevateTrading is using Docker:

* To install the Telegram Bot [Condor](https://github.com/Elevate-Trading/condor), follow the instructions in the [ElevateTrading Docs](https://elevate-trading.com/condor/installation/) site.

* To install the CLI-based ElevateTrading client, follow the instructions below.

Alternatively, if you are building new connectors/strategies or adding custom code, see the [Install from Source](https://elevate-trading.com/client/installation/#source-installation) section in the documentation.

### Install ElevateTrading with Docker

Install [Docker Compose website](https://docs.docker.com/compose/install/).

Clone the repo and use the provided `docker-compose.yml` file:

```bash
# Clone the repository
git clone https://github.com/Elevate-Trading/elevatetrading.git
cd elevatetrading

# Run Setup & Deploy
make setup
make deploy

# Attach to the running instance
docker attach elevatetrading
```

### Install ElevateTrading + Gateway DEX Middleware

Gateway provides standardized connectors for interacting with automatic market maker (AMM) decentralized exchanges (DEXs) across different blockchain networks.

To run ElevateTrading with Gateway, clone the repo and answer `y` when prompted after running `make setup`

```yaml
# Clone the repository
git clone https://github.com/Elevate-Trading/elevatetrading.git
cd elevatetrading
```
```bash
make setup

# Answer `y` when prompted
Include Gateway? [y/N]
```

Then run:
```bash
make deploy

# Attach to the running instance
docker attach elevatetrading
```

By default, Gateway will start in development mode with unencrypted HTTP endpoints. To run in production model with encrypted HTTPS, use the `DEV=false` flag and run `gateway generate-certs` in ElevateTrading to generate the certificates needed. See [Development vs Production Modes](http://elevate-trading.com/gateway/installation/#development-vs-production-modes) for more information.

---

For comprehensive installation instructions and troubleshooting, visit our [Installation](https://elevate-trading.com/installation/) documentation.

## Getting Help

If you encounter issues or have questions, here's how you can get assistance:

* Consult our [FAQ](https://elevate-trading.com/faq/), [Troubleshooting Guide](https://elevate-trading.com/troubleshooting/), or [Glossary](https://elevate-trading.com/glossary/)
* To report bugs or suggest features, submit a [Github issue](https://github.com/Elevate-Trading/elevatetrading/issues)

We pledge that we will not use the information/data you provide us for trading purposes nor share them with third parties.

## Exchange Connectors

ElevateTrading connectors standardize REST and WebSocket API interfaces to different types of exchanges, enabling you to build sophisticated trading strategies that can be deployed across many exchanges with minimal changes.

### Connector Types

We classify exchange connectors into three main categories:

* **CLOB CEX**: Centralized exchanges with central limit order books that take custody of your funds. Connect via API keys.
  - **Spot**: Trading spot markets
  - **Perpetual**: Trading perpetual futures markets

* **CLOB DEX**: Decentralized exchanges with on-chain central limit order books. Non-custodial, connect via wallet keys.
  - **Spot**: Trading spot markets on-chain
  - **Perpetual**: Trading perpetual futures on-chain

* **AMM DEX**: Decentralized exchanges using Automated Market Maker protocols. Non-custodial, connect via Gateway middleware.
  - **Router**: DEX aggregators that find optimal swap routes
  - **AMM**: Traditional constant product (x*y=k) pools
  - **CLMM**: Concentrated Liquidity Market Maker pools with custom price ranges

### Exchange Sponsors

We are grateful for the following exchanges that support the development and maintenance of ElevateTrading via broker partnerships and sponsorships.

| Exchange | Type | Sub-Type(s) | Connector ID(s) | Discount |
|------|------|------|-------|----------|
| [Binance](https://elevate-trading.com/exchanges/binance/) | CLOB CEX | Spot, Perpetual | `binance`, `binance_perpetual` | [![Sign up for Binance using ElevateTrading's referral link for a 10% discount!](https://img.shields.io/static/v1?label=Fee&message=%2d10%25&color=orange)](https://accounts.binance.com/register?ref=CBWO4LU6) |
| [BitMart](https://elevate-trading.com/exchanges/bitmart/) | CLOB CEX | Spot, Perpetual | `bitmart`, `bitmart_perpetual` | [![Sign up for BitMart using ElevateTrading's referral link!](https://img.shields.io/static/v1?label=Sponsor&message=Link&color=orange)](https://www.bitmart.com/invite/ElevateTrading/en) |
| [Bitget](https://elevate-trading.com/exchanges/bitget/) | CLOB CEX | Spot, Perpetual | `bitget`, `bitget_perpetual` | [![Sign up for Bitget using ElevateTrading's referral link!](https://img.shields.io/static/v1?label=Sponsor&message=Link&color=orange)](https://www.bitget.com/expressly?channelCode=v9cb&vipCode=26rr&languageType=0) |
| [Derive](https://elevate-trading.com/exchanges/derive/) | CLOB DEX | Spot, Perpetual | `derive`, `derive_perpetual` | [![Sign up for Derive using ElevateTrading's referral link!](https://img.shields.io/static/v1?label=Sponsor&message=Link&color=orange)](https://www.derive.xyz/invite/7SA0V) |
| [dYdX](https://elevate-trading.com/exchanges/dydx/) | CLOB DEX | Perpetual | `dydx_v4_perpetual` | - |
| [Gate.io](https://elevate-trading.com/exchanges/gate-io/) | CLOB CEX | Spot, Perpetual | `gate_io`, `gate_io_perpetual` | [![Sign up for Gate.io using ElevateTrading's referral link for a 20% discount!](https://img.shields.io/static/v1?label=Fee&message=%2d20%25&color=orange)](https://www.gate.io/referral/invite/HBOTGATE_0_103) |
| [HTX (Huobi)](https://elevate-trading.com/exchanges/htx/) | CLOB CEX | Spot | `htx` | [![Sign up for HTX using ElevateTrading's referral link for a 20% discount!](https://img.shields.io/static/v1?label=Fee&message=%2d20%25&color=orange)](https://www.htx.com.pk/invite/en-us/1h?invite_code=re4w9223) |
| [Hyperliquid](https://elevate-trading.com/exchanges/hyperliquid/) | CLOB DEX | Spot, Perpetual | `hyperliquid`, `hyperliquid_perpetual` | - |
| [KuCoin](https://elevate-trading.com/exchanges/kucoin/) | CLOB CEX | Spot, Perpetual | `kucoin`, `kucoin_perpetual` | [![Sign up for Kucoin using ElevateTrading's referral link for a 20% discount!](https://img.shields.io/static/v1?label=Fee&message=%2d20%25&color=orange)](https://www.kucoin.com/r/af/elevatetrading) |
| [OKX](https://elevate-trading.com/exchanges/okx/) | CLOB CEX | Spot, Perpetual | `okx`, `okx_perpetual` | [![Sign up for OKX using ElevateTrading's referral link for a 20% discount!](https://img.shields.io/static/v1?label=Fee&message=%2d20%25&color=orange)](https://www.okx.com/join/1931920269) |
| [XRP Ledger](https://elevate-trading.com/exchanges/xrpl/) | CLOB DEX | Spot | `xrpl` | - |

### Other Exchange Connectors

Currently, the master branch of ElevateTrading also includes the following exchange connectors, which are maintained and updated through the ElevateTrading Foundation governance process. See [Governance](https://elevate-trading.com/governance/) for more information.

| Exchange | Type | Sub-Type(s) | Connector ID(s) | Discount |
|------|------|------|-------|----------|
| [0x Protocol](https://elevate-trading.com/exchanges/gateway/0x/) | AMM DEX | Router | `0x` | - |
| [AscendEx](https://elevate-trading.com/exchanges/ascendex/) | CLOB CEX | Spot | `ascend_ex` | - |
| [Balancer](https://elevate-trading.com/exchanges/gateway/balancer/) | AMM DEX | AMM | `balancer` | - |
| [BingX](https://elevate-trading.com/exchanges/bing_x/) | CLOB CEX | Spot | `bing_x` | - |
| [Bitrue](https://elevate-trading.com/exchanges/bitrue/) | CLOB CEX | Spot | `bitrue` | - |
| [Bitstamp](https://elevate-trading.com/exchanges/bitstamp/) | CLOB CEX | Spot | `bitstamp` | - |
| [BTC Markets](https://elevate-trading.com/exchanges/btc-markets/) | CLOB CEX | Spot | `btc_markets` | - |
| [Bybit](https://elevate-trading.com/exchanges/bybit/) | CLOB CEX | Spot, Perpetual | `bybit`, `bybit_perpetual` | - |
| [Coinbase](https://elevate-trading.com/exchanges/coinbase/) | CLOB CEX | Spot | `coinbase_advanced_trade` | - |
| [Cube](https://elevate-trading.com/exchanges/cube/) | CLOB CEX | Spot | `cube` | - |
| [Curve](https://elevate-trading.com/exchanges/gateway/curve/) | AMM DEX | AMM | `curve` | - |
| [Dexalot](https://elevate-trading.com/exchanges/dexalot/) | CLOB DEX | Spot | `dexalot` | - |
| [Injective Helix](https://elevate-trading.com/exchanges/injective/) | CLOB DEX | Spot, Perpetual | `injective_v2`, `injective_v2_perpetual` | - |
| [Jupiter](https://elevate-trading.com/exchanges/gateway/jupiter/) | AMM DEX | Router | `jupiter` | - |
| [Kraken](https://elevate-trading.com/exchanges/kraken/) | CLOB CEX | Spot | `kraken` | - |
| [Meteora](https://elevate-trading.com/exchanges/gateway/meteora/) | AMM DEX | CLMM | `meteora` | - |
| [MEXC](https://elevate-trading.com/exchanges/mexc/) | CLOB CEX | Spot | `mexc` | - |
| [PancakeSwap](https://elevate-trading.com/exchanges/gateway/pancakeswap/) | AMM DEX | AMM | `pancakeswap` | - |
| [QuickSwap](https://elevate-trading.com/exchanges/gateway/quickswap/) | AMM DEX | AMM | `quickswap` | - |
| [Raydium](https://elevate-trading.com/exchanges/gateway/raydium/) | AMM DEX | AMM, CLMM | `raydium` | - |
| [SushiSwap](https://elevate-trading.com/exchanges/gateway/sushiswap/) | AMM DEX | AMM | `sushiswap` | - |
| [Trader Joe](https://elevate-trading.com/exchanges/gateway/traderjoe/) | AMM DEX | AMM | `traderjoe` | - |
| [Uniswap](https://elevate-trading.com/exchanges/gateway/uniswap/) | AMM DEX | Router, AMM, CLMM | `uniswap` | - |
| [Vertex](https://elevate-trading.com/exchanges/vertex/) | CLOB DEX | Spot | `vertex` | - |

## Other ElevateTrading Repos

* [Condor](https://github.com/Elevate-Trading/condor): Telegram Interface for ElevateTrading
* [ElevateTrading API](https://github.com/Elevate-Trading/elevatetrading-api): The central hub for running ElevateTrading trading bots
* [ElevateTrading MCP](https://github.com/Elevate-Trading/mcp): Enables AI assistants like Claude and Gemini to interact with ElevateTrading for automated cryptocurrency trading across multiple exchanges.
* [Quants Lab](https://github.com/Elevate-Trading/quants-lab): Jupyter notebooks that enable you to fetch data and perform research using ElevateTrading
* [Gateway](https://github.com/Elevate-Trading/gateway): Typescript based API client for DEX connectors
* [ElevateTrading Site](https://github.com/Elevate-Trading/elevatetrading-site): Official documentation for ElevateTrading - we welcome contributions here too!

## Contributions

The ElevateTrading architecture features modular components that can be maintained and extended by individual community members.

We welcome contributions from the community! Please review these [guidelines](./CONTRIBUTING.md) before submitting a pull request.

To have your exchange connector or other pull request merged into the codebase, please submit a New Connector Proposal or Pull Request Proposal, following these [guidelines](https://elevate-trading.com/about/proposals/). Note that you will need some amount of [HBOT tokens](https://etherscan.io/token/0xe5097d9baeafb89f9bcb78c9290d545db5f9e9cb) in your Ethereum wallet to submit a proposal.

## Legal

* **License**: ElevateTrading is open source and licensed under [Apache 2.0](./LICENSE).
* **Data collection**: See [Reporting](https://elevate-trading.com/reporting/) for information on anonymous data collection and reporting in ElevateTrading.
