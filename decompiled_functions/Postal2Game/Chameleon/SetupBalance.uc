Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.Chameleon.SetupBalance'
function SetupBalance()
{
	local @NULL tuner;

	// End:0x89
	foreach __NFUN_304__(Class'FPSGame.ChameleonTuner', tuner)
	{
		// End:0x6C
		if(bDidSetupBalance)
		{
			__NFUN_232__("Found multiple ChameleonTuner's in the current level -- there must only be one!");
		}
		DesiredBalance = tuner.Balance;
		bDidSetupBalance = true;		
	}	
	return;
}
