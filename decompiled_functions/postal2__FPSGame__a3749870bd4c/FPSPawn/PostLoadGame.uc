Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPawn.PostLoadGame'
event PostLoadGame()
{
	// End:0x64
	if(__NFUN_129__(bPostLoadCalled))
	{
		super(Actor).PostLoadGame();
		bPostLoadCalled = true;
		bInitializeAnimation = false;
		// End:0x35
		if(__NFUN_152__(Health, 0))
		{
			SetupDeadAfterLoad();			
		}
		else
		{
			// End:0x5E
			if(__NFUN_255__(SaveAnim, 'None'))
			{
				PlayAnimAt(SaveAnim, SaveRate,,, SaveFrame);				
			}
			else
			{
				ChangeAnimation();
			}
		}
	}
	return;
}
