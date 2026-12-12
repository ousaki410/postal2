Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.InitPlacedBot'
function InitPlacedBot()
{
	local @NULL C;

	__NFUN_231__(__NFUN_112__("Init placed bot ", string(C)));
	BotTeam = FindTeamFor(C);
	// End:0x7B
	if(__NFUN_119__(Bot(C), none))
	{
		Bot(C).InitializeSkill(AdjustedDifficulty);
		// End:0x7B
		if(__NFUN_119__(R, none))
		{
			R.InitBot(Bot(C));
		}
	}
	BotTeam.AddToTeam(C);
	// End:0xB4
	if(__NFUN_119__(R, none))
	{
		ChangeName(C, R.PlayerName, false);
	}
	return;
}
