Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.DoRetreat'
function DoRetreat()
{
	// End:0x1B
	if(__NFUN_130__(LostContact(9.0000000), LoseEnemy()))
	{
		return;
	}
	// End:0x35
	if(Squad.PickRetreatDestination(self))
	{
		__NFUN_113__('Retreating');
	}
	// End:0x51
	if(__NFUN_514__(Enemy))
	{
		bFrustrated = true;
		__NFUN_113__('TacticalMove');
		return;
	}
	// End:0x5F
	if(LoseEnemy())
	{
		return;		
	}
	else
	{
		DoStakeOut();
	}
	return;
}
