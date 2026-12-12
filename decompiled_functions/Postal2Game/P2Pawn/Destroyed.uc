Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.Destroyed'
simulated function Destroyed()
{
	local @NULL p2game;

	// End:0x116
	if(__NFUN_129__(bDeleteMe))
	{
		p2game = P2GameInfoSingle(Level.Game);
		// End:0x74
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bPersistent, __NFUN_119__(p2game, none)), __NFUN_119__(p2game.TheGameState, none)), bChunkedUp))
		{
			p2game.TheGameState.AddPersistentPawn(self);
		}
		UnhookRagdoll();
		GiveBackRagdoll();
		// End:0xB1
		if(__NFUN_129__(bPlayer))
		{
			// End:0xB1
			if(__NFUN_130__(bReportDeath, __NFUN_119__(p2game, none)))
			{
				p2game.RemoveDeadBody(self);
			}
		}
		DestroyAllInventory();
		// End:0xD9
		if(__NFUN_119__(bloodpool, none))
		{
			DetachFromBone(bloodpool);
			bloodpool.__NFUN_279__();
		}
		StopPeeingPants();
		// End:0xF6
		if(__NFUN_119__(myMarker, none))
		{
			myMarker.__NFUN_279__();
		}
		// End:0x10D
		if(__NFUN_119__(PlayerShadow, none))
		{
			PlayerShadow.__NFUN_279__();
		}
		super.Destroyed();		
	}
	else
	{
		__NFUN_231__(__NFUN_112__(string(self), " ERROR: bDeleteMe already set in P2Pawn::Destroyed"));
	}
	return;
}
