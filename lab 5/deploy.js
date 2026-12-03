const { ethers } = require("ethers");
const fs = require("fs");

// ========== Switch RPC for AWS / IBM Cloud here ==========
// const RPC_URL = "AWS_ETHEREUM_RPC";
const RPC_URL = "IBM_CLOUD_ETHEREUM_RPC";
const PRIVATE_KEY = "YOUR_WALLET_PRIVATE_KEY";

async function main() {
    const provider = new ethers.JsonRpcProvider(RPC_URL);
    const signer = new ethers.Wallet(PRIVATE_KEY, provider);

    const contractJson = fs.readFileSync("./CasinoBet.json", "utf8");
    const contractArtifact = JSON.parse(contractJson);

    const factory = new ethers.ContractFactory(
        contractArtifact.abi,
        contractArtifact.bytecode,
        signer
    );
    const contract = await factory.deploy();
    await contract.waitForDeployment();
    console.log("Contract deployed at:", await contract.getAddress());
}

main().catch(console.error);
