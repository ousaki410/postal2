Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamGame.TooManyBots'
function TooManyBots()
{
	local @NULL botToRemove;

	// End:0xA7
	if(__NFUN_130__(__NFUN_119__(botToRemove.PlayerReplicationInfo, none), __NFUN_119__(botToRemove.PlayerReplicationInfo.Team, none)))
	{
		// End:0x80
		if(__NFUN_114__(botToRemove.PlayerReplicationInfo.Team, Teams[0]))
		{
			// End:0x7D
			if(__NFUN_150__(Teams[0].Size, Teams[1].Size))
			{
				return false;
			}			
		}
		else
		{
			// End:0xA7
			if(__NFUN_150__(Teams[1].Size, Teams[0].Size))
			{
				return false;
			}
		}
	}
	return super(MPGameInfo).TooManyBots(botToRemove);
	return;
}
