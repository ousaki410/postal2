Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.SoundThing.TurnOn'
function TurnOn()
{
	local float InitialDelay;

	bFirstTime = true;
	DelayBetweenRepeats = PickFloat(Settings.General.DelayBetweenRepeats);
	InitialDelay = PickFloat(Settings.General.InitialDelay);
	// End:0x76
	if(__NFUN_154__(int(Settings.General.RepeatMode), int(1)))
	{
		RepeatCount = PickInt(Settings.General.RepeatCount);		
	}
	else
	{
		RepeatCount = 0;
	}
	bRunning = true;
	// End:0xA0
	if(__NFUN_177__(InitialDelay, 0.0000000))
	{
		__NFUN_280__(InitialDelay, false);		
	}
	else
	{
		PlayIt();
	}
	return;
}
