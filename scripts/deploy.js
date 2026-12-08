const { ethers } = require("hardhat");

async function main() {
  console.log("Deploying GovernanceDAO...");

  const Factory = await ethers.getContractFactory("GovernanceDAO");
  const contract = await Factory.deploy();
  await contract.deployed();

  console.log("GovernanceDAO deployed to:", contract.address);
}

main().then(() => process.exit(0)).catch((error) => { console.error(error); process.exit(1); });
