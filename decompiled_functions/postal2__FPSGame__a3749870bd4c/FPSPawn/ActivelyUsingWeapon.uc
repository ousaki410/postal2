Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPawn.ActivelyUsingWeapon'
function ActivelyUsingWeapon()
{
	local bool ReturnValue;

	// End:0x37
	if(__NFUN_130__(PressingFire(), __NFUN_132__(Weapon.__NFUN_281__('NormalFire'), Weapon.__NFUN_281__('AltFire'))))
	{
		return true;
	}
	return false;
	return;
}
