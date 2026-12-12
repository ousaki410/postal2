Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.AddToTrail'
function AddToTrail()
{
	local @NULL Loc;

	// End:0x15
	if(__NFUN_154__(__NFUN_163__(TrailHead), 10))
	{
		TrailHead = 0;
	}
	// End:0x28
	if(__NFUN_150__(TrailCount, 10))
	{
		__NFUN_165__(TrailCount);
	}
	Trail[TrailHead].Loc = Loc;
	Trail[TrailHead].Yaw = Yaw;
	return;
}
