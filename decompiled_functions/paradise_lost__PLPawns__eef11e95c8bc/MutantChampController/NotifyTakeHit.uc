Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0x0D
	if(__NFUN_114__(MutantChamp, none))
	{
		return;
	}
	// End:0x4B
	if(__NFUN_130__(__NFUN_178__(float(MutantChamp.Health), __NFUN_171__(MutantChamp.HealthMax, StunHealthPct)), __NFUN_129__(IsStunned())))
	{
		__NFUN_113__('StunStart');
	}
	return;
}
