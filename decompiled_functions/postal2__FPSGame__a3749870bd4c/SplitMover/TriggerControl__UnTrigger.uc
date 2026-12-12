Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.SplitMover.TriggerControl.UnTrigger'
function UnTrigger()
{
	local @NULL Other;

	// End:0x3E
	if(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_242__(PickMoverPathAndCheckLock(Other, Other.Location, Vector(Other.Rotation)), false)))
	{
		return;
	}
	__NFUN_166__(numTriggerEvents);
	// End:0x88
	if(__NFUN_152__(numTriggerEvents, 0))
	{
		numTriggerEvents = 0;
		SavedTrigger = Other;
		Instigator = EventInstigator;
		SavedTrigger.BeginEvent();
		__NFUN_113__('TriggerControl', 'Close');
	}
	return;
}
