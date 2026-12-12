Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.CheckToRevivePawns'
function CheckToRevivePawns()
{
	local @NULL fpawn;

	// End:0x148
	if(__NFUN_130__(__NFUN_150__(SliderPawnsActive, SliderPawnGoal), __NFUN_150__(SliderPawnsActive, SliderPawnsTotal)))
	{
		// End:0x34
		foreach __NFUN_313__(Class'Postal2Game.P2Player', p2p)
		{
			// End:0x34
			break;			
		}		
		pplayer = p2p.MyPawn;
		// End:0x147
		foreach __NFUN_313__(Class'FPSGame.FPSPawn', fpawn)
		{
			// End:0x146
			if(__NFUN_130__(fpawn.bSliderStasis, __NFUN_119__(LambController(fpawn.Controller), none)))
			{
				usedist = __NFUN_225__(__NFUN_216__(fpawn.Location, pplayer.Location));
				usedot = __NFUN_219__(__NFUN_226__(__NFUN_216__(fpawn.Location, pplayer.Location)), Vector(pplayer.Rotation));
				// End:0x146
				if(__NFUN_130__(__NFUN_177__(usedist, float(800)), __NFUN_176__(usedot, 0.1000000)))
				{
					LambController(fpawn.Controller).ComeOutOfSliderStasis();
					// End:0x146
					if(__NFUN_132__(__NFUN_153__(SliderPawnsActive, SliderPawnGoal), __NFUN_154__(SliderPawnsActive, SliderPawnsTotal)))
					{
						// End:0x147
						break;
					}
				}
			}			
		}		
	}
	return;
}
