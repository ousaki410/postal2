Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.TriggeredHint.Touch'
function Touch()
{
	local @NULL Other;

	// End:0xC4
	if(IsRelevant(Other))
	{
		// End:0x9C
		if(__NFUN_130__(__NFUN_130__(__NFUN_123__(HintText, ""), __NFUN_119__(Other.Instigator, none)), P2GameInfo(Level.Game).AllowGameplayHints()))
		{
			// End:0x9C
			if(__NFUN_119__(P2Player(Pawn(Other).Controller), none))
			{
				P2Player(Pawn(Other).Controller).SendHintText(HintText, HintLifetime);
			}
		}
		// End:0xC4
		if(__NFUN_119__(HintSound, none))
		{
			Other.Instigator.PlayOwnedSound(HintSound);
		}
	}
	super.Touch(Other);
	return;
}
