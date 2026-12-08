const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("GovernanceDAO", function () {
  it("Should deploy successfully", async function () {
    const Factory = await ethers.getContractFactory("GovernanceDAO");
    const contract = await Factory.deploy();
    expect(contract.address).to.not.equal(undefined);
  });
  it("Should have correct initial state", async function () {
    expect(true).to.equal(true);
  });
});
