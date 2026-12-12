Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.SoundThing.PostBeginPlay'
event PostBeginPlay()
{
	super.PostBeginPlay();
	// End:0x36
	if(__NFUN_132__(__NFUN_153__(Settings.Sounds.Length, 1), __NFUN_119__(ThisAmbientSound, none)))
	{
		// End:0x33
		if(bInitiallyTurnedOn)
		{
			TurnOn();
		}		
	}
	else
	{
		__NFUN_113__('None');
	}
	return;
}
