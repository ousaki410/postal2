Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.PickBotToReassign'
function PickBotToReassign()
{
	local @NULL ReturnValue;

	B = SquadMembers;
	J0x0B:

	// End:0x104 [Loop If]
	if(__NFUN_119__(B, none))
	{
		// End:0xED
		if(__NFUN_129__(B.PlayerReplicationInfo.bOutOfLives))
		{
			val = __NFUN_225__(__NFUN_216__(B.Pawn.Location, SquadObjective.Location));
			// End:0x7D
			if(__NFUN_114__(B, SquadLeader))
			{
				__NFUN_185__(val, 10000000.0000000);
			}
			Suitability = BotSuitability(B);
			// End:0xED
			if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Best, none), __NFUN_177__(Suitability, BestSuitability)), __NFUN_130__(__NFUN_180__(Suitability, BestSuitability), __NFUN_177__(val, BestVal))))
			{
				Best = B;
				BestVal = val;
				BestSuitability = Suitability;
			}
		}
		B = B.NextSquadMember;
		// [Loop Continue]
		goto J0x0B;
	}
	return Best;
	return;
}
