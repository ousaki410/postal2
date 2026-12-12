Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.UpdateTrail'
function UpdateTrail()
{
	local @NULL Loc;

	// End:0x67
	if(__NFUN_129__(bIsRunning))
	{
		// End:0x29
		if(__NFUN_154__(TrailCount, 0))
		{
			AddToTrail(Loc, Yaw);			
		}
		else
		{
			Distance = __NFUN_225__(__NFUN_216__(Loc, Trail[TrailHead].Loc));
			// End:0x67
			if(__NFUN_177__(Distance, TrailUpdateDistance))
			{
				AddToTrail(Loc, Yaw);
			}
		}
	}
	return;
}
