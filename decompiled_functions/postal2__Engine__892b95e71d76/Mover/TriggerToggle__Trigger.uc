Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Mover.TriggerToggle.Trigger'
function Trigger()
{
	local @NULL Other;

	SavedTrigger = Other;
	Instigator = EventInstigator;
	// End:0x30
	if(__NFUN_119__(SavedTrigger, none))
	{
		SavedTrigger.BeginEvent();
	}
	// End:0x61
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
