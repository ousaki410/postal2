Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedController.GetMyPlayer'
function GetMyPlayer()
{
	local @NULL ReturnValue;

	// End:0x4A
	if(__NFUN_132__(__NFUN_114__(MyPlayerController, none), __NFUN_114__(MyPlayerController.Pawn, none)))
	{
		// End:0x49
		foreach __NFUN_313__(Class'Engine.PlayerController', MyPlayerController)
		{
			// End:0x48
			if(__NFUN_119__(MyPlayerController.Pawn, none))
			{
				// End:0x49
				break;
			}			
		}		
	}
	// End:0x57
	if(__NFUN_114__(MyPlayerController, none))
	{
		return none;
	}
	return MyPlayerController.Pawn;
	return;
}
