Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.KillBot'
function KillBot()
{
	local @NULL C;

	B = Bot(C);
	// End:0xA6
	if(__NFUN_119__(B, none))
	{
		// End:0x53
		if(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)))
		{
			MinPlayers = __NFUN_250__(__NFUN_147__(MinPlayers, 1), __NFUN_147__(__NFUN_146__(NumPlayers, NumBots), 1));
		}
		// End:0x8D
		if(__NFUN_119__(B.Pawn, none))
		{
			B.Pawn.KilledBy(B.Pawn);
		}
		// End:0xA4
		if(__NFUN_119__(B, none))
		{
			B.__NFUN_279__();
		}
		return true;
	}
	return false;
	return;
}
