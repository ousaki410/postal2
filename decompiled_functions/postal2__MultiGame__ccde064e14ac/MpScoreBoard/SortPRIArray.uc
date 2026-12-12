Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.SortPRIArray'
simulated function SortPRIArray()
{
	local int i;

	i = 0;
	J0x07:

	// End:0xEE [Loop If]
	if(__NFUN_150__(i, __NFUN_147__(GRI.PRIArray.Length, 1)))
	{
		j = __NFUN_146__(i, 1);
		J0x31:

		// End:0xE4 [Loop If]
		if(__NFUN_150__(j, GRI.PRIArray.Length))
		{
			// End:0xDA
			if(__NFUN_129__(PlayersInOrder(GRI.PRIArray[i], GRI.PRIArray[j])))
			{
				tmp = GRI.PRIArray[i];
				GRI.PRIArray[i] = GRI.PRIArray[j];
				GRI.PRIArray[j] = tmp;
			}
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x31;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	j = 1;
	i = 0;
	J0xFC:

	// End:0x17D [Loop If]
	if(__NFUN_150__(i, GRI.PRIArray.Length))
	{
		PRI = MpPlayerReplicationInfo(GRI.PRIArray[i]);
		// End:0x14F
		if(__NFUN_119__(PRI, none))
		{
			PRI.Ranking = 0;
		}
		// End:0x173
		if(IncludeOnScoreboard(PRI))
		{
			PRI.Ranking = __NFUN_165__(j);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xFC;
	}
	return;
}
