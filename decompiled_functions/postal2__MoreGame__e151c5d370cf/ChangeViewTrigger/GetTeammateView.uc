Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ChangeViewTrigger.GetTeammateView'
function GetTeammateView()
{
	local @NULL WhatTeam;

	CScore = -9999;
	CHigh = none;
	C = Level.ControllerList;
	J0x26:

	// End:0xEB [Loop If]
	if(__NFUN_119__(C, none))
	{
		// End:0xD4
		if(__NFUN_130__(__NFUN_130__(__NFUN_177__(C.PlayerReplicationInfo.Score, float(CScore)), __NFUN_114__(C.PlayerReplicationInfo.Team, WhatTeam)), __NFUN_119__(C.Pawn, none)))
		{
			// End:0xD4
			if(__NFUN_151__(C.Pawn.Health, 0))
			{
				CScore = int(C.PlayerReplicationInfo.Score);
				CHigh = C;
			}
		}
		C = C.nextController;
		// [Loop Continue]
		goto J0x26;
	}
	// End:0x119
	if(__NFUN_119__(CHigh, none))
	{
		// End:0x119
		if(__NFUN_119__(CHigh.Pawn, none))
		{
			return CHigh.Pawn;
		}
	}
	return none;
	return;
}
