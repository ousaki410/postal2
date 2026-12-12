Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.ZoneTrigger.Touch'
function Touch()
{
	local @NULL Other;

	// End:0x9F
	if(IsRelevant(Other))
	{
		// End:0x69
		if(__NFUN_255__(Event, 'None'))
		{
			// End:0x68
			foreach __NFUN_304__(Class'Engine.ZoneInfo', Z)
			{
				// End:0x67
				if(__NFUN_254__(Z.ZoneTag, Event))
				{
					Z.Trigger(Other, Other.Instigator);
				}				
			}			
		}
		// End:0x92
		if(__NFUN_123__(Message, ""))
		{
			Other.Instigator.ClientMessage(Message);
		}
		// End:0x9F
		if(bTriggerOnceOnly)
		{
			__NFUN_262__(false);
		}
	}
	return;
}
