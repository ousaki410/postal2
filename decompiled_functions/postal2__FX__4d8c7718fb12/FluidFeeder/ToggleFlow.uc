Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidFeeder.ToggleFlow'
function ToggleFlow()
{
	local float TimeToStop;

	bFlowing = bIsOn;
	// End:0x28
	if(__NFUN_119__(FSplash, none))
	{
		FSplash.EnableSpawnAll(false);
	}
	// End:0x43
	if(__NFUN_119__(MyFire, none))
	{
		MyFire.StopStarter(false);
	}
	bStoppedFlow = __NFUN_129__(bIsOn);
	// End:0x63
	if(bStoppedFlow)
	{
		bStoppedOnce = true;
	}
	SeverLinks(TimeToStop, bIsOn);
	super.ToggleFlow(TimeToStop, bIsOn);
	// End:0x99
	if(__NFUN_129__(__NFUN_281__('Dying')))
	{
		__NFUN_113__('Dying');
	}
	return;
}
