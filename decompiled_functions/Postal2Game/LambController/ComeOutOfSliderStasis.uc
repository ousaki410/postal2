Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.ComeOutOfSliderStasis'
function ComeOutOfSliderStasis()
{
	local @NULL UseLoc;

	// End:0x1B2
	if(FPSPawn(Pawn).bSliderStasis)
	{
		bCollideWorld = true;
		FPSPawn(Pawn).__NFUN_262__(true, true, true);
		UseLoc = Pawn.Location;
		__NFUN_184__(UseLoc.Z, float(1));
		// End:0x196
		if(Pawn.__NFUN_267__(UseLoc))
		{
			FPSPawn(Pawn).bSliderStasis = false;
			FPSPawn(Pawn).bHidden = false;
			ComeOutOfStasis(false);
			__NFUN_165__(P2GameInfo(Level.Game).SliderPawnsActive);
			// End:0x193
			if(__NFUN_154__(P2GameInfo(Level.Game).LogStasis, 1))
			{
				__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " Active again! i was pawn number "), string(P2GameInfo(Level.Game).PawnsActive)), " and sliders active "), string(P2GameInfo(Level.Game).SliderPawnsActive)), " and slider max "), string(P2GameInfo(Level.Game).SliderPawnsTotal)));
			}			
		}
		else
		{
			bCollideWorld = false;
			FPSPawn(Pawn).__NFUN_262__(false, false, false);
		}
	}
	return;
}
