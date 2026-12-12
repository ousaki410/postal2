Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.ConvertNonImportants'
function ConvertNonImportants()
{
	local Class NewClass;

	// End:0x1F
	if(__NFUN_114__(contclass, none))
	{
		contclass = NewClass.default.ControllerClass;
	}
	// End:0x2CF
	foreach __NFUN_313__(Class'FPSGame.FPSPawn', checkpawn)
	{
		// End:0x2CE
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(checkpawn.bPlayer), __NFUN_129__(checkpawn.bSliderStasis)), __NFUN_132__(__NFUN_129__(bNoMales), checkpawn.bIsFemale)), __NFUN_132__(__NFUN_129__(bNoFemales), __NFUN_129__(checkpawn.bIsFemale))), __NFUN_119__(BystanderController(checkpawn.Controller), none)), __NFUN_114__(CashierController(checkpawn.Controller), none)), __NFUN_114__(RWSController(checkpawn.Controller), none)), __NFUN_129__(__NFUN_258__(checkpawn.Class, NewClass))))
		{
			UseLoc = checkpawn.Location;
			userot = checkpawn.Rotation;
			checkpawn.__NFUN_279__();
			NewPawn = __NFUN_278__(NewClass,,, UseLoc, userot);
			// End:0x2CE
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(NewPawn, none), __NFUN_114__(NewPawn.Controller, none)), __NFUN_151__(NewPawn.Health, 0)))
			{
				// End:0x1B2
				if(__NFUN_119__(contclass, none))
				{
					NewPawn.Controller = __NFUN_278__(contclass);
				}
				// End:0x2C2
				if(__NFUN_119__(NewPawn.Controller, none))
				{
					NewPawn.Controller.Possess(NewPawn);
					NewPawn.CheckForAIScript();
					// End:0x211
					if(bHatesPlayer)
					{
						NewPawn.bPlayerIsEnemy = bHatesPlayer;
					}
					// End:0x247
					if(__NFUN_130__(bGunCrazy, __NFUN_119__(P2Pawn(NewPawn), none)))
					{
						P2Pawn(NewPawn).bGunCrazy = bGunCrazy;
					}
					checkinv = NewPawn.Inventory;
					J0x25B:

					// End:0x2BF [Loop If]
					if(__NFUN_119__(checkinv, none))
					{
						// End:0x2A8
						if(__NFUN_130__(__NFUN_119__(P2PowerupInv(checkinv), none), __NFUN_155__(P2PowerupInv(checkinv).UseForErrands, 0)))
						{
							NewPawn.DeleteInventory(checkinv);
							// [Explicit Break]
							goto J0x2BF;
						}
						checkinv = checkinv.Inventory;
						// [Loop Continue]
						goto J0x25B;
					}
					J0x2BF:

					// End:0x2CE
					continue;
				}
				NewPawn.__NFUN_279__();
			}
		}		
	}	
	return;
}
