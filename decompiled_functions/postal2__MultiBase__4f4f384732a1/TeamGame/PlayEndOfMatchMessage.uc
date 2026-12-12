Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamGame.PlayEndOfMatchMessage'
function PlayEndOfMatchMessage()
{
	local @NULL C;

	C = Level.ControllerList;
	J0x14:

	// End:0xDD [Loop If]
	if(__NFUN_119__(C, none))
	{
		// End:0xC6
		if(C.__NFUN_303__('MpPlayer'))
		{
			// End:0xC6
			if(__NFUN_119__(C.PlayerReplicationInfo.Team, none))
			{
				// End:0x9F
				if(__NFUN_177__(Teams[0].Score, Teams[1].Score))
				{
					MpPlayer(C).PlayAnnouncement(Teams[0].default.TeamWinSound, 1, true);					
				}
				else
				{
					MpPlayer(C).PlayAnnouncement(Teams[1].default.TeamWinSound, 1, true);
				}
			}
		}
		C = C.nextController;
		// [Loop Continue]
		goto J0x14;
	}
	return;
}
