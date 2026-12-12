Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.SetThisDaysErrandsComplete'
function SetThisDaysErrandsComplete()
{
	local int DayI;

	// End:0x17
	if(__NFUN_129__(GetPlayer().DebugEnabled()))
	{
		return;
	}
	j = 0;
	J0x1E:

	// End:0x70 [Loop If]
	if(__NFUN_150__(j, Days[DayI].Errands.Length))
	{
		SetThisErrandComplete(Days[DayI].Errands[j].UniqueName);
		__NFUN_165__(j);
		// [Loop Continue]
		goto J0x1E;
	}
	return;
}
