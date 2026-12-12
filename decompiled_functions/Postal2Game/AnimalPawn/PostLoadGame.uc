Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalPawn.PostLoadGame'
event PostLoadGame()
{
	// End:0x87
	if(__NFUN_129__(bPostLoadCalled))
	{
		bPostLoadCalled = true;
		bInitializeAnimation = false;
		// End:0x2F
		if(__NFUN_152__(Health, 0))
		{
			SetupDeadAfterLoad();			
		}
		else
		{
			// End:0x61
			if(__NFUN_132__(__NFUN_114__(LambController(Controller), none), LambController(Controller).ChangeAnimationOnLoad()))
			{
				ChangeAnimation();				
			}
			else
			{
				// End:0x87
				if(__NFUN_255__(SaveAnim, 'None'))
				{
					PlayAnimAt(SaveAnim, SaveRate,,, SaveFrame);
				}
			}
		}
	}
	return;
}
