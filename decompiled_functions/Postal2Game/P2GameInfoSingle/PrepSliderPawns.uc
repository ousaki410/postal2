Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.PrepSliderPawns'
function PrepSliderPawns()
{
	local @NULL fpawn;

	userange = __NFUN_147__(SliderPawnsActive, SliderPawnGoal);
	rangehalf = __NFUN_145__(userange, 2);
	J0x21:

	// End:0x12F [Loop If]
	if(__NFUN_151__(SliderPawnsActive, SliderPawnGoal))
	{
		// End:0x124
		foreach __NFUN_313__(Class'FPSGame.FPSPawn', fpawn)
		{
			// End:0x10E
			if(__NFUN_151__(SliderPawnsActive, SliderPawnGoal))
			{
				userand = __NFUN_167__(userange);
				// End:0x104
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(fpawn.bUsePawnSlider, __NFUN_129__(fpawn.bPersistent)), __NFUN_129__(fpawn.bSliderStasis)), __NFUN_119__(LambController(fpawn.Controller), none)), __NFUN_153__(userand, rangehalf)))
				{
					LambController(fpawn.Controller).GoIntoSliderStasis();
					userange = __NFUN_147__(SliderPawnsActive, SliderPawnGoal);
					rangehalf = __NFUN_145__(userange, 2);
				}
				__NFUN_165__(HitCount);				
			}
			else
			{
				// End:0x124
				break;
			}
			// End:0x123
			if(__NFUN_151__(HitCount, 5000))
			{				
				return;
			}			
		}		
		__NFUN_165__(LoopCount);
		// [Loop Continue]
		goto J0x21;
	}
	return;
}
