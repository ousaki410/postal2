Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_ChangeWeapon.StillTicking'
function StillTicking()
{
	local @NULL C;

	// End:0x0D
	if(__NFUN_129__(bWaitUntilReady))
	{
		return false;
	}
	// End:0x6D
	if(C.Pawn.Weapon.__NFUN_281__('Idle'))
	{
		C.CurrentAction = none;
		__NFUN_165__(C.ActionNum);
		C.__NFUN_113__('Scripting', 'Begin');
		return false;		
	}
	else
	{
		return true;
	}
	return;
}
