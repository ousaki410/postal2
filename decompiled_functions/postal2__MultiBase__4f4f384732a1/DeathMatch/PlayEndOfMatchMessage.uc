Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.PlayEndOfMatchMessage'
function PlayEndOfMatchMessage()
{
	local @NULL C;

	C = Level.ControllerList;
	J0x14:

	// End:0xC9 [Loop If]
	if(__NFUN_119__(C, none))
	{
		// End:0xB2
		if(__NFUN_130__(C.__NFUN_303__('MpPlayer'), __NFUN_129__(C.PlayerReplicationInfo.bOnlySpectator)))
		{
			// End:0x94
			if(__NFUN_114__(C.PlayerReplicationInfo, GameReplicationInfo.Winner))
			{
				MpPlayer(C).PlayAnnouncement(EndGameSound[0], 1, true);				
			}
			else
			{
				MpPlayer(C).PlayAnnouncement(EndGameSound[1], 1, true);
			}
		}
		C = C.nextController;
		// [Loop Continue]
		goto J0x14;
	}
	// End:0xF0
	if(__NFUN_119__(EndGameFocus, none))
	{
		__NFUN_278__(Class'MultiBase.PartyHardMusic', EndGameFocus,, EndGameFocus.Location);
	}
	return;
}
