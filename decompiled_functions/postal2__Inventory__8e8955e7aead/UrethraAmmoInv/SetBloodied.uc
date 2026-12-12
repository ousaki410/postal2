Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.UrethraAmmoInv.SetBloodied'
function SetBloodied()
{
	local bool bOn;

	// End:0x37
	if(__NFUN_130__(bOn, Class'Postal2Game.P2Player'.static.BloodMode()))
	{
		Bloodied = 1;
		AmmoAmountToReturnToNormal = 3;
		bAmmoNotNormal = true;		
	}
	else
	{
		Bloodied = 0;
	}
	return;
}
