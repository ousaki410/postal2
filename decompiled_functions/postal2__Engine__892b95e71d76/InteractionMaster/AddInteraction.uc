Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.InteractionMaster.AddInteraction'
event AddInteraction()
{
	local string InteractionName;

	NewInteractionClass = Class<Interaction>(DynamicLoadObject(InteractionName, Class'Core.Class'));
	// End:0x12E
	if(__NFUN_119__(NewInteractionClass, none))
	{
		NewInteraction = new NewInteractionClass;
		// End:0xF8
		if(__NFUN_119__(NewInteraction, none))
		{
			// End:0xAB
			if(__NFUN_119__(AttachTo, none))
			{
				AttachTo.LocalInteractions.Length = __NFUN_146__(AttachTo.LocalInteractions.Length, 1);
				AttachTo.LocalInteractions[__NFUN_147__(AttachTo.LocalInteractions.Length, 1)] = NewInteraction;
				NewInteraction.ViewportOwner = AttachTo;				
			}
			else
			{
				GlobalInteractions.Length = __NFUN_146__(GlobalInteractions.Length, 1);
				GlobalInteractions[__NFUN_147__(GlobalInteractions.Length, 1)] = NewInteraction;
			}
			NewInteraction.Initialize();
			NewInteraction.Master = self;
			return NewInteraction;			
		}
		else
		{
			__NFUN_231__(__NFUN_112__(__NFUN_112__("Could not create interaction [", InteractionName), "]"), 'IMaster');
		}		
	}
	else
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__("Could not load interaction [", InteractionName), "]"), 'IMaster');
	}
	return none;
	return;
}
