Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.SetAlertness'
function SetAlertness()
{
	local float NewAlertness;

	// End:0x58
	if(__NFUN_181__(Pawn.Alertness, NewAlertness))
	{
		__NFUN_184__(Pawn.PeripheralVision, __NFUN_171__(0.7070000, __NFUN_175__(Pawn.Alertness, NewAlertness)));
		Pawn.Alertness = NewAlertness;
	}
	return;
}
