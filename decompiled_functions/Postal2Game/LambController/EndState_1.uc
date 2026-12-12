Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.StasisState.EndState'
function EndState()
{
	local @NULL checkg;

	bStasis = false;
	// End:0xDE
	if(__NFUN_119__(FPSPawn(Pawn), none))
	{
		FPSPawn(Pawn).PrepAfterStasis();
		// End:0xB1
		if(__NFUN_154__(P2GameInfo(Level.Game).LogStasis, 1))
		{
			__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(Pawn), ": turning controller "), string(self)), " back on and going to state "), string(MyOldState)), " dont renew is "));
		}
		checkg = FPSGameInfo(Level.Game);
		checkg.PawnOutOfStasis(Pawn);
	}
	MyOldState = 'Thinking';
	return;
}
