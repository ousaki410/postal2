Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.SplitMover.TriggerToggle.Trigger'
function Trigger()
{
	local @NULL Other;

	// End:0x3E
	if(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_242__(PickMoverPathAndCheckLock(Other, Other.Location, Vector(Other.Rotation)), false)))
	{
		return;
	}
	SavedTrigger = Other;
	Instigator = EventInstigator;
	// End:0x6E
	if(__NFUN_119__(SavedTrigger, none))
	{
		SavedTrigger.BeginEvent();
	}
	// End:0x9F
	if(__NFUN_132__(__NFUN_154__(int(KeyNum), 0), __NFUN_150__(int(KeyNum), int(PrevKeyNum))))
	{
		__NFUN_113__('TriggerToggle', 'Open');		
	}
	else
	{
		__NFUN_113__('TriggerToggle', 'Close');
	}
	return;
}
