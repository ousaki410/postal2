Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.ChangeToNewClothes'
function ChangeToNewClothes()
{
	local Class UseNewClass;

	UseNewClass = Class<ClothesInv>(NewClothes);
	UseCurrClass = Class<ClothesInv>(CurrentClothes);
	// End:0x90
	if(__NFUN_130__(UseNewClass.default.bAllowSwap, __NFUN_132__(UseCurrClass.default.bAllowKeep, P2GameInfoSingle(Level.Game).VerifySeqTime())))
	{
		MyPawn.SelectedItem = Powerups(MyPawn.CreateInventoryByClass(UseCurrClass));
	}
	i = 0;
	J0x97:

	// End:0xE0 [Loop If]
	if(__NFUN_150__(i, 7))
	{
		// End:0xD6
		if(__NFUN_119__(MyPawn.Boltons[i].part, none))
		{
			MyPawn.DestroyBolton(i);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x97;
	}
	MyPawn.SwitchToNewMesh(UseNewClass.default.BodyMesh, UseNewClass.default.BodySkin, UseNewClass.default.HeadMesh, UseNewClass.default.HeadSkin);
	MyPawn.Boltons[7] = UseNewClass.default.Bolton;
	MyPawn.SetupBolton(7);
	// End:0x1A2
	if(__NFUN_119__(MyPawn.Boltons[7].part, none))
	{
		MyPawn.Boltons[7].part.SetRelativeLocation(UseNewClass.default.BoltonRelativeLocation);
	}
	i = 0;
	J0x1A9:

	// End:0x1F2 [Loop If]
	if(__NFUN_150__(i, 7))
	{
		// End:0x1E8
		if(__NFUN_119__(MyPawn.Boltons[i].part, none))
		{
			MyPawn.DestroyBolton(i);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1A9;
	}
	i = 0;
	J0x1F9:

	// End:0x2AF [Loop If]
	if(__NFUN_150__(i, UseNewClass.default.xBoltons.Length))
	{
		MyPawn.Boltons[i] = UseNewClass.default.xBoltons[i];
		MyPawn.SetupBolton(i);
		// End:0x2A5
		if(__NFUN_119__(MyPawn.Boltons[i].part, none))
		{
			MyPawn.Boltons[i].part.SetRelativeLocation(UseNewClass.default.xBoltonsRelativeLocation[i]);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1F9;
	}
	ChangeAllWeaponHandTextures(UseNewClass.default.HandsTexture, UseNewClass.default.FootTexture);
	P2HUD(myHUD).ChangeHudSplats(UseNewClass.default.HudSplats);
	// End:0x46D
	if(__NFUN_119__(CurrentClothes, NewClothes))
	{
		// End:0x3DE
		foreach __NFUN_321__(Class'Postal2Game.P2Pawn', CheckP, 4096.0000000, MyPawn.Location)
		{
			personc = PersonController(CheckP.Controller);
			// End:0x3DD
			if(__NFUN_119__(personc, none))
			{
				policec = PoliceController(CheckP.Controller);
				// End:0x3BE
				if(personc.CanSeePawn(CheckP, MyPawn))
				{
					// End:0x3BB
					if(__NFUN_119__(policec, none))
					{
						// End:0x3B4
						if(Class<ClothesInv>(NewClothes).default.bIsCopUniform)
						{
							policec.HandleNewImpersonator(MyPawn);
						}
						__NFUN_165__(Count);
					}
					// End:0x3DD
					continue;
				}
				// End:0x3DD
				if(__NFUN_114__(policec, none))
				{
					personc.LostAttackerToDisguise(MyPawn);
				}
			}			
		}		
		// End:0x46D
		if(__NFUN_154__(Count, 0))
		{
			P2GameInfoSingle(Level.Game).TheGameState.ResetCopRadioTime();
			// End:0x46C
			foreach __NFUN_321__(Class'Postal2Game.P2Pawn', CheckP, 4096.0000000, MyPawn.Location)
			{
				policec = PoliceController(CheckP.Controller);
				// End:0x46B
				if(__NFUN_119__(policec, none))
				{
					policec.LostAttackerToDisguise(MyPawn);
				}				
			}			
		}
	}
	CurrentClothes = NewClothes;
	return;
}
