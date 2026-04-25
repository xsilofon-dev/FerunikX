const PhoenixSnapshot = artifacts.require("PhoenixSnapshot");
const PhoenixNFT = artifacts.require("PhoenixNFT");

contract("Phoenix Contracts", (accounts) => {
  let snapshotInstance;
  let nftInstance;
  const owner = accounts[0];

  before(async () => {
    snapshotInstance = await PhoenixSnapshot.deployed();
    nftInstance = await PhoenixNFT.deployed();
  });

  describe("PhoenixSnapshot", () => {
    it("should create a new snapshot", async () => {
      const cid = "QmTest123";
      const hash = web3.utils.keccak256("test_data");
      const metadata = JSON.stringify({ size: "10GB" });
      const size = 10 * 1024 * 1024 * 1024;

      const tx = await snapshotInstance.createSnapshot(cid, hash, metadata, size, { from: owner });
      
      assert.equal(tx.logs[0].event, "SnapshotCreated", "SnapshotCreated event should be emitted");
      const snapshotId = tx.logs[0].args.snapshotId;
      
      const snapshot = await snapshotInstance.getSnapshot(snapshotId);
      assert.equal(snapshot.ipfsCid, cid, "CID should match");
    });

    it("should verify a snapshot", async () => {
      const cid = "QmVerify";
      const hash = web3.utils.keccak256("verify_data");
      const tx = await snapshotInstance.createSnapshot(cid, hash, "{}", 0, { from: owner });
      const snapshotId = tx.logs[0].args.snapshotId;

      const isValid = await snapshotInstance.verifySnapshot.call(snapshotId, hash);
      assert.isTrue(isValid, "Snapshot should be valid with correct hash");
    });
  });

  describe("PhoenixNFT", () => {
    it("should mint a new NFT", async () => {
      const uri = "ipfs://QmMetadata";
      const tx = await nftInstance.mintSnapshot(owner, uri, { from: owner });
      
      assert.equal(await nftInstance.ownerOf(1), owner, "Owner should be correct");
      assert.equal(await nftInstance.tokenURI(1), uri, "URI should match");
    });

    it("should increment token IDs", async () => {
      await nftInstance.mintSnapshot(owner, "ipfs://2", { from: owner });
      const total = await nftInstance.totalSupply();
      assert.equal(total.toNumber(), 2, "Total supply should be 2");
    });
  });
});
