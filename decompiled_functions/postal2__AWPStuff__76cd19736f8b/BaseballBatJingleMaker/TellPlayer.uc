Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.BaseballBatJingleMaker.TellPlayer'
function TellPlayer()
{
	local float Dist;

	Dist = __NFUN_225__(__NFUN_216__(StartLocation, BounceLocation));
	Feet = __NFUN_172__(__NFUN_171__(Dist, 0.4700000), float(12));
	// End:0x68
	if(__NFUN_151__(int(Feet), 45))
	{
		PlayerController(Pawn(Owner).Controller).ReceiveLocalizedMessage(Class'AWPStuff.BaseballMessage', int(Feet));
	}
	return;
}
