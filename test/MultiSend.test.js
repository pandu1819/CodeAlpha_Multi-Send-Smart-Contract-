const { expect } = require("chai");

describe("MultiSend", function () {
  it("Should split ETH equally among recipients", async function () {
    const [owner, addr1, addr2, addr3] = await ethers.getSigners();
    const MultiSend = await ethers.getContractFactory("MultiSend");
    const multiSend = await MultiSend.deploy();
    await multiSend.deployed();

    const recipients = [addr1.address, addr2.address, addr3.address];
    const tx = await multiSend.multiSend(recipients, { value: ethers.utils.parseEther("3") });

    await tx.wait();

    expect(await ethers.provider.getBalance(addr1.address)).to.be.above(ethers.utils.parseEther("10000.9"));
  });
});

