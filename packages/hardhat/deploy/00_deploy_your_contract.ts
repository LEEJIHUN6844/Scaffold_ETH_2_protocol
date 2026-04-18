import { HardhatRuntimeEnvironment } from "hardhat/types";
import { DeployFunction } from "hardhat-deploy/types";
import { Contract } from "ethers";

/**
 * Deploys a contract named "TipJar" using the deployer account
 *
 * @param hre HardhatRuntimeEnvironment object.
 */
const deployTipJar: DeployFunction = async function (hre: HardhatRuntimeEnvironment) {
  const { deployer } = await hre.getNamedAccounts();
  const { deploy } = hre.deployments;

  await deploy("TipJar", {
    from: deployer,
    args: [],
    log: true,
    autoMine: true,
  });

  const tipJarContract = await hre.ethers.getContract<Contract>("TipJar", deployer);
  console.log("🚀 TipJar 배포 완료! 컨트랙트 주소:", await tipJarContract.getAddress());
};

export default deployTipJar;

deployTipJar.tags = ["TipJar"];
