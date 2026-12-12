Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MPGameStats.EndGame'
function EndGame()
{
	local string Reason;

	Out = __NFUN_112__(__NFUN_112__(__NFUN_112__(Header(), "EG"), __NFUN_236__(9)), Reason);
	GRI = Level.Game.GameReplicationInfo;
	i = 0;
	J0x43:

	// End:0x195 [Loop If]
	if(__NFUN_150__(i, GRI.PRIArray.Length))
	{
		PRI = GRI.PRIArray[i];
		// End:0x18B
		if(__NFUN_130__(__NFUN_129__(PRI.bOnlySpectator), __NFUN_129__(PRI.bBot)))
		{
			PRIs.Length = __NFUN_146__(PRIs.Length, 1);
			j = 0;
			J0xB7:

			// End:0x17A [Loop If]
			if(__NFUN_150__(j, __NFUN_147__(PRIs.Length, 1)))
			{
				// End:0x170
				if(__NFUN_132__(__NFUN_176__(PRIs[j].Score, PRI.Score), __NFUN_130__(__NFUN_180__(PRIs[j].Score, PRI.Score), __NFUN_177__(PRIs[j].Deaths, PRI.Deaths))))
				{
					t = PRIs[j];
					PRIs[j] = PRI;
					PRI = t;
				}
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0xB7;
			}
			PRIs[j] = PRI;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x43;
	}
	i = 0;
	J0x19C:

	// End:0x22A [Loop If]
	if(__NFUN_150__(i, PRIs.Length))
	{
		// End:0x220
		if(__NFUN_123__(MpPlayer(PRIs[i].Owner).StatsPassword, ""))
		{
			Out = __NFUN_112__(__NFUN_112__(__NFUN_112__(Out, __NFUN_236__(9)), PRIs[i].PlayerName), MpPlayer(PRIs[i].Owner).StatsPassword);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x19C;
	}
	Logf(Out);
	return;
}
