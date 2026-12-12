Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.NormalizeThem'
exec function NormalizeThem()
{
	local bool bSilent;

	// End:0x24
	if(__NFUN_129__(RecordCheater("NormalizeThem", __NFUN_129__(bSilent))))
	{
		return;
	}
	// End:0x25F
	foreach Outer.__NFUN_313__(Class'BasePeople.PersonPawn', CheckP)
	{
		// End:0x25E
		if(__NFUN_119__(PersonController(CheckP.Controller), none))
		{
			// End:0x1E1
			if(__NFUN_130__(__NFUN_129__(P2GameInfo(Outer.Level.Game).TheyHateMeMode()), __NFUN_129__(P2GameInfo(Outer.Level.Game).InHestonmode())))
			{
				CheckP.bGunCrazy = CheckP.default.bGunCrazy;
				CheckP.Cajones = CheckP.default.Cajones;
				CheckP.GroundSpeed = CheckP.default.GroundSpeed;
				CheckP.PainThreshold = CheckP.default.PainThreshold;
				CheckP.bPlayerIsEnemy = CheckP.default.bPlayerIsEnemy;
				CheckP.bPlayerIsFriend = CheckP.default.bPlayerIsFriend;
				// End:0x1E1
				if(__NFUN_129__(CheckP.bSliderStasis))
				{
					CheckP.Controller.__NFUN_279__();
					CheckP.Controller = none;
					CheckP.Controller = Outer.__NFUN_278__(CheckP.ControllerClass);
					CheckP.Controller.Possess(CheckP);
				}
			}
			CheckP.bHasViolentWeapon = false;
			CheckP.bHasDistanceWeapon = false;
			CheckP.bGotDefaultInventory = false;
			CheckP.DestroyAllInventory();
			CheckP.AddDefaultInventory();
			// End:0x25E
			if(__NFUN_129__(CheckP.bSliderStasis))
			{
				CheckP.Controller.Reset();
			}
		}		
	}	
	bPeeAll = false;
	// End:0x298
	if(__NFUN_129__(bSilent))
	{
		Outer.ClientMessage("Cheat: NormalizeThem");
	}
	return;
}
