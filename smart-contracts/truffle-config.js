module.exports = {
  networks: {
    development: {
      host: "127.0.0.1",
      port: 8545,
      network_id: "*",
    },
    sepolia: {
      provider: () => {
        const HDWalletProvider = require('@truffle/hdwallet-provider');
        const rpcUrl = process.env.ETHEREUM_TESTNET_RPC_URL || "https://sepolia.infura.io/v3/YOUR_KEY";
        const privateKey = process.env.PRIVATE_KEY;
        return new HDWalletProvider(privateKey, rpcUrl);
      },
      network_id: 11155111,
      gas: 5500000,
      confirmations: 2,
      timeoutBlocks: 200,
      skipDryRun: true
    }
  },
  compilers: {
    solc: {
      version: "0.8.20",
      settings: {
        optimizer: {
          enabled: true,
          runs: 200
        }
      }
    }
  }
};
