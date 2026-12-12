Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.Destroyed'
simulated event Destroyed()
{
	local @NULL Next;

	// End:0x1A
	if(__NFUN_119__(AdminManager, none))
	{
		AdminManager.DoLogout();
	}
	// End:0x58
	if(__NFUN_119__(Pawn, none))
	{
		Pawn.Health = 0;
		Pawn.Died(self, Class'Engine.Suicided', Pawn.Location);
	}
	myHUD.__NFUN_279__();
	myHUD = none;
	SubtitleManager = none;
	J0x72:

	// End:0xAB [Loop If]
	if(__NFUN_119__(FreeMoves, none))
	{
		Next = FreeMoves.NextMove;
		FreeMoves.__NFUN_279__();
		FreeMoves = Next;
		// [Loop Continue]
		goto J0x72;
	}
	J0xAB:

	// End:0xE4 [Loop If]
	if(__NFUN_119__(SavedMoves, none))
	{
		Next = SavedMoves.NextMove;
		SavedMoves.__NFUN_279__();
		SavedMoves = Next;
		// [Loop Continue]
		goto J0xAB;
	}
	super.Destroyed();
	return;
}
