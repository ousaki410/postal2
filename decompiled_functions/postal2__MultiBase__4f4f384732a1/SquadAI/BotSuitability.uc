Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.BotSuitability'
function BotSuitability()
{
	local @NULL B;

	// End:0x1F
	if(__NFUN_114__(Class<MpPawn>(B.PawnClass), none))
	{
		return 0.0000000;
	}
	// End:0x53
	if(__NFUN_254__(GetOrders(), 'Defend'))
	{
		return __NFUN_175__(1.0000000, Class<MpPawn>(B.PawnClass).default.AttackSuitability);
	}
	return Class<MpPawn>(B.PawnClass).default.AttackSuitability;
	return;
}
