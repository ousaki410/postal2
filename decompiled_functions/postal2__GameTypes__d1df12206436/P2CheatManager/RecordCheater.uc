Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.RecordCheater'
function RecordCheater()
{
	local string CheatName;

	// End:0x1E
	if(__NFUN_129__(P2Player(Outer).CheatsAllowed()))
	{
		return false;		
	}
	else
	{
		// End:0xC3
		if(P2GameInfoSingle(Outer.Level.Game).bWarnedCheater)
		{
			// End:0x5F
			if(__NFUN_123__(CheatName, ""))
			{
				__NFUN_231__(CheatName, 'CheatUsed');
			}
			P2GameInfoSingle(Outer.Level.Game).TheGameState.PlayerCheated(__NFUN_168__("Used cheat", CheatName));
			// End:0xBE
			if(bCommentOnIt)
			{
				P2Player(Outer).CommentOnCheating();
			}
			return true;			
		}
		else
		{
			Outer.ClientMessage("WARNING! Using cheat codes will disable achievements for the current save file. This is your only warning!");
			P2GameInfoSingle(Outer.Level.Game).bWarnedCheater = true;
			P2GameInfoSingle(Outer.Level.Game).__NFUN_536__();
			return false;
		}
	}
	return;
}
