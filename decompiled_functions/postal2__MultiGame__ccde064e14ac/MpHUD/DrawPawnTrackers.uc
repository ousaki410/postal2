Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpHUD.DrawPawnTrackers'
simulated function DrawPawnTrackers()
{
	local @NULL Canvas;

	PlayerPawn = PlayerOwner.Pawn;
	// End:0x21
	if(__NFUN_114__(PlayerPawn, none))
	{
		return;
	}
	__NFUN_229__(PlayerPawn.GetViewRotation(), X, Y, Z);
	// End:0x1B8
	foreach __NFUN_313__(Class'Engine.Pawn', P)
	{
		// End:0x1B7
		if(__NFUN_130__(__NFUN_119__(P, PlayerPawn), __NFUN_129__(P.bInvulnerableBody)))
		{
			vecPawnView = __NFUN_216__(__NFUN_216__(P.Location, PlayerPawn.Location), __NFUN_213__(PlayerPawn.EyeHeight, vect(0.0000000, 0.0000000, 1.0000000)));
			// End:0x1B7
			if(PawnIsVisible(vecPawnView, X, P))
			{
				L = __NFUN_215__(P.Location, __NFUN_212__(vect(0.0000000, 0.0000000, 1.0000000), P.CollisionHeight));
				V = PlayerOwner.Player.Console.WorldToScreen(L, __NFUN_215__(PlayerPawn.Location, __NFUN_213__(PlayerPawn.EyeHeight, vect(0.0000000, 0.0000000, 1.0000000))), PlayerPawn.Rotation);
				// End:0x1B7
				if(__NFUN_130__(PawnIsValid(vecPawnView, X, P), PawnIsInRange(P)))
				{
					DrawPawnInfo(Canvas, V.X, V.Y, P);
				}
			}
		}		
	}	
	return;
}
