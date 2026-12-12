Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.StasisState.BeginState'
function BeginState()
{
	local @NULL checkg;

	PrintThisState();
	FPSPawn(Pawn).PrepBeforeStasis();
	bStasis = true;
	// End:0x35
	if(__NFUN_281__('LegMotionToTarget'))
	{
		bPreserveMotionValues = true;
	}
	FPSPawn(Pawn).StopAcc();
	// End:0xB5
	if(__NFUN_154__(P2GameInfo(Level.Game).LogStasis, 1))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(Pawn), ": turning off controller "), string(self)), " and saving state "), string(MyOldState)));
	}
	checkg = FPSGameInfo(Level.Game);
	checkg.PawnInStasis(Pawn);
	return;
}
