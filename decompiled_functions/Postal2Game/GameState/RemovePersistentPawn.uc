Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.RemovePersistentPawn'
function RemovePersistentPawn()
{
	local @NULL NewPawn;

	// End:0x50
	if(__NFUN_122__(NewPawn.OrigLevelName, ""))
	{
		NewPawn.OrigLevelName = P2GameInfo(Level.Game).ParseLevelName(Level.GetLocalURL());
	}
	// End:0xA0
	if(__NFUN_124__(__NFUN_234__(NewPawn.OrigLevelName, 4), ".fuk"))
	{
		NewPawn.OrigLevelName = __NFUN_128__(NewPawn.OrigLevelName, __NFUN_147__(__NFUN_125__(NewPawn.OrigLevelName), 4));
	}
	i = 0;
	J0xA7:

	// End:0x126 [Loop If]
	if(__NFUN_150__(i, PawnsArr.Length))
	{
		// End:0x11C
		if(__NFUN_130__(__NFUN_254__(PawnsArr[i].Tag, NewPawn.Tag), __NFUN_124__(PawnsArr[i].LevelName, NewPawn.OrigLevelName)))
		{
			PawnsArr.Remove(i, 1);
			NewPawn.bTravelledWithPlayer = false;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xA7;
	}
	return;
}
