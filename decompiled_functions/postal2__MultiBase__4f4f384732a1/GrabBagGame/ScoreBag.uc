Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.GrabBagGame.ScoreBag'
function ScoreBag()
{
	local @NULL Scorer;

	__NFUN_184__(Scorer.PlayerReplicationInfo.Score, float(Amount));
	// End:0x121
	if(__NFUN_119__(PlayerController(Scorer), none))
	{
		// End:0xE7
		if(__NFUN_130__(__NFUN_119__(Scorer.Pawn, none), __NFUN_151__(Scorer.Pawn.Health, 0)))
		{
			// End:0x8C
			if(__NFUN_151__(Amount, 0))
			{
				PlayerController(Scorer).ReceiveLocalizedMessage(Class'MultiBase.GBMessage', 5);				
			}
			else
			{
				// End:0xC9
				if(__NFUN_177__(Scorer.PlayerReplicationInfo.Score, float(0)))
				{
					PlayerController(Scorer).ReceiveLocalizedMessage(Class'MultiBase.GBMessage3', 5);					
				}
				else
				{
					PlayerController(Scorer).ReceiveLocalizedMessage(Class'MultiBase.GBMessage2', 5);
				}
			}			
		}
		else
		{
			// End:0x121
			if(__NFUN_180__(Scorer.PlayerReplicationInfo.Score, float(0)))
			{
				PlayerController(Scorer).ReceiveLocalizedMessage(Class'MultiBase.GBMessage2', 5);
			}
		}
	}
	CheckScore(Scorer.PlayerReplicationInfo);
	// End:0x15D
	if(bOverTime)
	{
		EndGame(Scorer.PlayerReplicationInfo, "timelimit");
	}
	return;
}
