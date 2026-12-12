Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MarchingInfo.Timer'
function Timer()
{
	local int i;

	i = __NFUN_167__(PawnList.Length);
	// End:0x47
	if(__NFUN_153__(i, 0))
	{
		mkr = __NFUN_278__(TellThemMarker, PawnList[i],, PawnList[i].Location);
	}
	return;
}
