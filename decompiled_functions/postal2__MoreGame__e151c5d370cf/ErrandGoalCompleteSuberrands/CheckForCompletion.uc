Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ErrandGoalCompleteSuberrands.CheckForCompletion'
function CheckForCompletion()
{
	local @NULL Other;

	// End:0x30
	if(__NFUN_119__(Other, none))
	{
		PSG = P2GameInfoSingle(Other.Level.Game);		
	}
	else
	{
		// End:0x60
		if(__NFUN_119__(Another, none))
		{
			PSG = P2GameInfoSingle(Another.Level.Game);			
		}
		else
		{
			// End:0x90
			if(__NFUN_119__(ActionPawn, none))
			{
				PSG = P2GameInfoSingle(ActionPawn.Level.Game);				
			}
			else
			{
				__NFUN_232__(__NFUN_168__(string(self), "COULD NOT GET VALID LEVEL INFO!!!!!"));
			}
		}
	}
	i = 0;
	J0xC3:

	// End:0x129 [Loop If]
	if(__NFUN_150__(i, SuberrandName.Length))
	{
		__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(self), "check if"), SuberrandName[i]), "completed"));
		// End:0x11F
		if(__NFUN_129__(PSG.IsErrandCompleted(SuberrandName[i])))
		{
			return false;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xC3;
	}
	return true;
	return;
}
