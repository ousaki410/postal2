Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.Charismatic'
exec function Charismatic()
{
	local @NULL CheckP;

	// End:0x1B
	if(__NFUN_129__(RecordCheater("Charismatic", true)))
	{
		return;
	}
	P2GameInfoSingle(Outer.Level.Game).TheGameState.bCharisma = __NFUN_129__(P2GameInfoSingle(Outer.Level.Game).TheGameState.bCharisma);
	// End:0x121
	if(P2GameInfoSingle(Outer.Level.Game).TheGameState.bCharisma)
	{
		Outer.ClientMessage("Charisma ON");
		// End:0x11D
		foreach Outer.__NFUN_313__(Class'Postal2Game.P2Pawn', CheckP)
		{
			// End:0x11C
			if(__NFUN_129__(CheckP.bPlayerIsEnemy))
			{
				CheckP.bPlayerIsFriend = true;
				CheckP.FriendDamageThreshold = 1000.0000000;
			}			
		}				
	}
	else
	{
		Outer.ClientMessage("Charisma OFF");
		// End:0x177
		foreach Outer.__NFUN_313__(Class'Postal2Game.P2Pawn', CheckP)
		{
			CheckP.bPlayerIsFriend = CheckP.default.bPlayerIsFriend;			
		}		
	}
	return;
}
