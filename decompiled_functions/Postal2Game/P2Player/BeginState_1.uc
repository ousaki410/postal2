Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerSuicideByGrenade.BeginState'
simulated function BeginState()
{
	local @NULL Next;

	Pawn.bCanPickupInventory = false;
	Enemy = none;
	bBehindView = true;
	bFrozen = false;
	bPressedJump = false;
	FindGoodCameraView();
	ResetFOV();
	// End:0x77
	if(__NFUN_119__(P2GameInfo(Level.Game), none))
	{
		P2GameInfo(Level.Game).SetGeneralZoneFog(Pawn);
	}
	Pawn.SetTwistLook(0, 0);
	Pawn.bDoTorsoTwist = false;
	SwitchToHands(true);
	P2Pawn(Pawn).StopAcc();
	J0xB4:

	// End:0xED [Loop If]
	if(__NFUN_119__(SavedMoves, none))
	{
		Next = SavedMoves.NextMove;
		SavedMoves.__NFUN_279__();
		SavedMoves = Next;
		// [Loop Continue]
		goto J0xB4;
	}
	// End:0x10B
	if(__NFUN_119__(PendingMove, none))
	{
		PendingMove.__NFUN_279__();
		PendingMove = none;
	}
	return;
}
