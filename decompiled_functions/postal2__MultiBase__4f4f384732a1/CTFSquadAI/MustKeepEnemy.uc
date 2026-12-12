Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFSquadAI.MustKeepEnemy'
function MustKeepEnemy()
{
	local @NULL E;

	// End:0x3D
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(E, FriendlyFlag.Holder), __NFUN_119__(E, none)), __NFUN_151__(E.Health, 0)))
	{
		return true;
	}
	return false;
	return;
}
