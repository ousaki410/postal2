Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EInteraction.Tick'
event Tick()
{
	local float Delta;

	super.Tick(Delta);
	PlayerOwner = P2Player(ViewportOwner.Actor);
	// End:0x31
	if(__NFUN_114__(PlayerOwner, none))
	{
		return;
	}
	S = GetP2EUtils().GetCurrentMapFilename(PlayerOwner);
	// End:0x66
	if(__NFUN_122__(CurrentURL, ""))
	{
		CurrentURL = S;		
	}
	else
	{
		// End:0xA9
		if(__NFUN_123__(CurrentURL, S))
		{
			NotifyLevelChanged(CurrentURL, S);
			CurrentURL = S;
			// End:0xA9
			if(bAutoRemoveAfterLevelChange)
			{
				Master.RemoveInteraction(self);
			}
		}
	}
	GetP2EUtils().GetClientResolution(PlayerOwner, NewRes);
	// End:0xED
	if(__NFUN_218__(NewRes, CurrentResolution))
	{
		NotifyResolutionChanged(CurrentResolution, NewRes);
		CurrentResolution = NewRes;
	}
	return;
}
