Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.AttitudeTo'
function AttitudeTo()
{
	local @NULL Other;

	// End:0x1A
	if(Squad.FriendlyToward(Other))
	{
		return 5;
	}
	// End:0x26
	if(bFrustrated)
	{
		return 1;
	}
	// End:0x53
	if(__NFUN_177__(RelativeStrength(Other), __NFUN_175__(__NFUN_174__(Aggressiveness, 0.4400000), __NFUN_171__(Skill, 0.0600000))))
	{
		return 0;
	}
	return 1;
	return;
}
