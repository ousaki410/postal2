Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.InteractionMaster.RemoveInteraction'
event RemoveInteraction()
{
	local @NULL RemoveMe;

	// End:0x91
	if(__NFUN_119__(RemoveMe.ViewportOwner, none))
	{
		Index = 0;
		J0x1B:

		// End:0x8E [Loop If]
		if(__NFUN_150__(Index, RemoveMe.ViewportOwner.LocalInteractions.Length))
		{
			// End:0x84
			if(__NFUN_114__(RemoveMe.ViewportOwner.LocalInteractions[Index], RemoveMe))
			{
				RemoveMe.ViewportOwner.LocalInteractions.Remove(Index, 1);
				return;
			}
			__NFUN_165__(Index);
			// [Loop Continue]
			goto J0x1B;
		}		
	}
	else
	{
		Index = 0;
		J0x98:

		// End:0xD5 [Loop If]
		if(__NFUN_150__(Index, GlobalInteractions.Length))
		{
			// End:0xCB
			if(__NFUN_114__(GlobalInteractions[Index], RemoveMe))
			{
				GlobalInteractions.Remove(Index, 1);
				return;
			}
			__NFUN_165__(Index);
			// [Loop Continue]
			goto J0x98;
		}
	}
	__NFUN_231__(__NFUN_112__(__NFUN_112__("Could not remove interaction [", string(RemoveMe)), "] (Not Found)"), 'IMaster');
	return;
}
