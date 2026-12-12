Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.LostContact'
function LostContact()
{
	local float MaxTime;

	// End:0x0D
	if(__NFUN_114__(Enemy, none))
	{
		return true;
	}
	// End:0x35
	if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, __NFUN_245__(LastSeenTime, AcquireTime)), MaxTime))
	{
		return true;
	}
	return false;
	return;
}
