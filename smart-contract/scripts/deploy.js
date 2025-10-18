const hre = require("hardhat");

async function main() {
  // Get the contract factory
  const Token = await hre.ethers.getContractFactory("MyToken"); // replace "MyToken" with your actual contract name
  
  // Deploy it
  const token = await Token.deploy();
  
  // Wait for deployment to complete
  await token.waitForDeployment();

  console.log(`✅ MyToken deployed to: ${token.target}`);
}

// Run the main function and handle errors
main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
