Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.GoIntoSliderStasis'
function GoIntoSliderStasis()
{
	// End:0x199
	if(__NFUN_129__(FPSPawn(Pawn).bSliderStasis))
	{
		GoIntoStasis('SliderStasis');
		FPSPawn(Pawn).bSliderStasis = true;
		FPSPawn(Pawn).bHidden = true;
		bCollideWorld = false;
		FPSPawn(Pawn).__NFUN_262__(false, false, false);
		// End:0x17B
		if(__NFUN_154__(P2GameInfo(Level.Game).LogStasis, 1))
		{
			__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " GoIntoSliderStasis, i was pawn number "), string(P2GameInfo(Level.Game).PawnsActive)), " and sliders active "), string(P2GameInfo(Level.Game).SliderPawnsActive)), " and slider max "), string(P2GameInfo(Level.Game).SliderPawnsTotal)), " slider goal "), string(P2GameInfo(Level.Game).SliderPawnGoal)));
		}
		__NFUN_166__(P2GameInfo(Level.Game).SliderPawnsActive);
	}
	return;
}
