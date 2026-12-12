Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.LineOfSightHint.PlayerSeesMe'
event PlayerSeesMe()
{
	local @NULL P;

	// End:0x20
	if(__NFUN_123__(HintText, ""))
	{
		P.ClientMessage(HintText);
	}
	// End:0x3F
	if(__NFUN_119__(HintSound, none))
	{
		P.PlayOwnedSound(HintSound);
	}
	// End:0x53
	if(bTriggerOnceOnly)
	{
		bEnabled = false;		
	}
	else
	{
		// End:0x73
		if(__NFUN_177__(ReTriggerDelay, 0.0000000))
		{
			bEnabled = false;
			__NFUN_280__(ReTriggerDelay, false);
		}
	}
	return;
}
