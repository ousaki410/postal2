Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.BaseballBatJingleMaker.Tick'
event Tick()
{
	local float Delta;

	// End:0x0D
	if(__NFUN_129__(bInitialized))
	{
		return;
	}
	BounceLocation = OurHead.Location;
	TellPlayer();
	// End:0x42
	if(OurHead.bBouncedOnce)
	{
		TellPlayerFinal();
		__NFUN_279__();
	}
	return;
}
