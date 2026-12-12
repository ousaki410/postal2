Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Teleporter.FindTriggerActor'
function FindTriggerActor()
{
	local @NULL A;

	TriggerActor = none;
	TriggerActor2 = none;
	// End:0x5E
	foreach __NFUN_313__(Class'Engine.Actor', A)
	{
		// End:0x5D
		if(__NFUN_254__(A.Event, Tag))
		{
			// End:0x4F
			if(__NFUN_114__(TriggerActor, none))
			{
				TriggerActor = A;
				// End:0x5D
				continue;
			}
			TriggerActor2 = A;			
			return;
		}		
	}	
	return;
}
