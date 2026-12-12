Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamGame.CheckMaxLives'
function CheckMaxLives()
{
	local @NULL Scorer;

	// End:0x16E
	if(__NFUN_151__(MaxLives, 0))
	{
		// End:0x37
		if(__NFUN_130__(__NFUN_119__(Scorer, none), __NFUN_129__(Scorer.bOutOfLives)))
		{
			Living = Scorer;
		}
		bNoneLeft = true;
		C = Level.ControllerList;
		J0x53:

		// End:0x12D [Loop If]
		if(__NFUN_119__(C, none))
		{
			// End:0x116
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(C.PlayerReplicationInfo, none), C.bIsPlayer), __NFUN_129__(C.PlayerReplicationInfo.bOutOfLives)))
			{
				// End:0xC7
				if(__NFUN_114__(Living, none))
				{
					Living = C.PlayerReplicationInfo;					
				}
				else
				{
					// End:0x116
					if(__NFUN_130__(__NFUN_119__(C.PlayerReplicationInfo, Living), __NFUN_119__(C.PlayerReplicationInfo.Team, Living.Team)))
					{
						bNoneLeft = false;
						// [Explicit Break]
						goto J0x12D;
					}
				}
			}
			C = C.nextController;
			// [Loop Continue]
			goto J0x53;
		}
		J0x12D:

		// End:0x16E
		if(bNoneLeft)
		{
			// End:0x158
			if(__NFUN_119__(Living, none))
			{
				EndGame(Living, "LastMan");				
			}
			else
			{
				EndGame(Scorer, "LastMan");
			}
			return true;
		}
	}
	return false;
	return;
}
