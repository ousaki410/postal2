Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpPlayer.ServerShowPathToBase'
function ServerShowPathToBase()
{
	local int TeamNum;

	// End:0x52
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Pawn, none), __NFUN_114__(TeamGame(Level.Game), none)), __NFUN_129__(TeamGame(Level.Game).CanShowPathTo(self, TeamNum))))
	{
		return;
	}
	G = TeamGame(Level.Game).Teams[0].AI.Objectives;
	J0x88:

	// End:0x119 [Loop If]
	if(__NFUN_119__(G, none))
	{
		// End:0x102
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(G.bDisabled), __NFUN_154__(int(G.DefenderTeamIndex), TeamNum)), __NFUN_132__(__NFUN_114__(Best, none), __NFUN_150__(int(Best.DefensePriority), int(G.DefensePriority)))))
		{
			Best = G;
		}
		G = G.NextObjective;
		// [Loop Continue]
		goto J0x88;
	}
	// End:0x156
	if(__NFUN_130__(__NFUN_119__(Best, none), __NFUN_119__(__NFUN_517__(Best), none)))
	{
		__NFUN_278__(PathWhisps[TeamNum], Pawn,, Pawn.Location);
	}
	return;
}
