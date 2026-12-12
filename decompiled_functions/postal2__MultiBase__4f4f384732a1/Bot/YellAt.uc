Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.YellAt'
function YellAt()
{
	local @NULL Moron;

	// End:0x19
	if(__NFUN_114__(Enemy, none))
	{
		Threshold = 0.3000000;		
	}
	else
	{
		Threshold = 0.7000000;
	}
	// End:0x32
	if(__NFUN_176__(__NFUN_195__(), Threshold))
	{
		return;
	}
	SendMessage(none, 'FRIENDLYFIRE', 0, 5.0000000, 'Team');
	return;
}
