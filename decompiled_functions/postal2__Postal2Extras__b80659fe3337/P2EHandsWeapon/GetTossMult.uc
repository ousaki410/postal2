Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EHandsWeapon.GetTossMult'
function GetTossMult()
{
	local float ReturnValue;

	// End:0x1D
	if(__NFUN_181__(ChargeTime, float(0)))
	{
		return __NFUN_171__(ChargeTime, 2.0000000);		
	}
	else
	{
		return 1.0000000;
	}
	return;
}
