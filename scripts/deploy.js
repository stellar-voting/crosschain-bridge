const { ethers } = require("hardhat");

async function main() {
  console.log("Deploying CrossChainBridge...");

  const Factory = await ethers.getContractFactory("CrossChainBridge");
  const contract = await Factory.deploy();
  await contract.deployed();

  console.log("CrossChainBridge deployed to:", contract.address);
}

main().then(() => process.exit(0)).catch((error) => { console.error(error); process.exit(1); });
