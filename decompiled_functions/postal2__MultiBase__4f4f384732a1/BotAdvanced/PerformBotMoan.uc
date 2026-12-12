Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.BotAdvanced.PerformBotMoan'
function PerformBotMoan()
{
	local byte MoanType;

	// End:0x27
	if(__NFUN_132__(__NFUN_129__(bCanBotMoan), __NFUN_176__(Level.TimeSeconds, BotMoanTimeLast)))
	{
		return;
	}
	// End:0x5A
	if(__NFUN_130__(__NFUN_154__(int(MoanType), int(1)), __NFUN_176__(Level.TimeSeconds, __NFUN_174__(BotMoanTimeLast, BotMoanFiringTime))))
	{
		return;
	}
	BotMoanTimeLast = __NFUN_174__(Level.TimeSeconds, PlayBotMoan(MoanType));
	return;
}
