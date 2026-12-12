Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.StartupMessage.ClientReceive'
static simulated function ClientReceive()
{
	local @NULL P;

	super(LocalMessage).ClientReceive(P, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);
	// End:0x5D
	if(__NFUN_130__(__NFUN_130__(__NFUN_151__(Switch, 1), __NFUN_150__(Switch, 5)), __NFUN_119__(P.ViewTarget, none)))
	{
		P.PlayBeepSound();
	}
	return;
}
