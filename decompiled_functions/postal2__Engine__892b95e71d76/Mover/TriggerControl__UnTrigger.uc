Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Mover.TriggerControl.UnTrigger'
function UnTrigger()
{
	local @NULL Other;

	__NFUN_166__(numTriggerEvents);
	// End:0x4A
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
