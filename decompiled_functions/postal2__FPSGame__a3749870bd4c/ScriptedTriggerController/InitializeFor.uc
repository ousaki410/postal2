Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedTriggerController.InitializeFor'
function InitializeFor()
{
	local @NULL t;

	SequenceScript = t;
	ActionNum = 0;
	SequenceScript.SetActions(self);
	// End:0x34
	if(__NFUN_129__(bPendingDestroy))
	{
		__NFUN_113__('Scripting');
	}
	return;
}
