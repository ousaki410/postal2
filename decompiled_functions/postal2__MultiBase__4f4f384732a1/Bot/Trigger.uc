Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.Trigger'
function Trigger()
{
	local @NULL Other;

	// End:0x15
	if(TriggerScript(Other, EventInstigator))
	{
		return;
	}
	// End:0x3C
	if(__NFUN_132__(__NFUN_114__(Other, Pawn), __NFUN_152__(Pawn.Health, 0)))
	{
		return;
	}
	Squad.SetEnemy(self, EventInstigator);
	return;
}
