const PhoenixSnapshot = artifacts.require("PhoenixSnapshot");
const PhoenixNFT = artifacts.require("PhoenixNFT");

module.exports = async function (deployer) {
  await deployer.deploy(PhoenixSnapshot);
  await deployer.deploy(PhoenixNFT);
};
