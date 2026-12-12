Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SetAttacker'
function SetAttacker()
{
	local @NULL NewA;

	// End:0x107
	if(__NFUN_154__(int(MyPawn.PawnInitialState), int(12)))
	{
		bNoRanged = true;
		Inv = Pawn.Inventory;
		J0x35:

		// End:0xED [Loop If]
		if(__NFUN_119__(Inv, none))
		{
			// End:0xD6
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Weapon(Inv), none), __NFUN_129__(P2Weapon(Inv).bMeleeWeapon)), __NFUN_129__(Inv.__NFUN_303__('HandsWeapon'))), __NFUN_129__(Inv.__NFUN_303__('UrethraWeapon'))), __NFUN_129__(Inv.__NFUN_303__('FootWeapon'))), __NFUN_129__(Inv.__NFUN_303__('CellPhoneWeapon'))))
			{
				bNoRanged = false;
				// [Explicit Break]
				goto J0xED;
			}
			Inv = Inv.Inventory;
			// [Loop Continue]
			goto J0x35;
		}
		J0xED:

		// End:0x107
		if(bNoRanged)
		{
			MyPawn.PawnInitialState = 0;
		}
	}
	// End:0x168
	if(__NFUN_114__(Attacker, none))
	{
		SafePointStatus = 0;
		OldAttacker = FPSPawn(NewA);
		bNewOne = true;
		// End:0x165
		if(__NFUN_130__(__NFUN_119__(FPSPawn(NewA), none), __NFUN_129__(FPSPawn(NewA).bPlayer)))
		{
			bNewAttacker = true;
		}		
	}
	else
	{
		// End:0x1C5
		if(__NFUN_119__(OldAttacker, NewA))
		{
			SafePointStatus = 0;
			OldAttacker = Attacker;
			bNewOne = true;
			// End:0x1C5
			if(__NFUN_130__(__NFUN_119__(FPSPawn(NewA), none), __NFUN_129__(FPSPawn(NewA).bPlayer)))
			{
				bNewAttacker = true;
			}
		}
	}
	Attacker = FPSPawn(NewA);
	// End:0x24E
	if(__NFUN_154__(P2GameInfo(Level.Game).LogStates, 1))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(MyPawn), " SetAttacker called "), string(Attacker)), " my state "), string(__NFUN_284__())), " old state "), string(MyOldState)));
	}
	// End:0x28B
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bNewOne, __NFUN_114__(PlayerAttackedMe, none)), __NFUN_119__(Attacker, none)), Attacker.bPlayer))
	{
		PlayerFirstTimeAttacker();
	}
	// End:0x2DB
	if(__NFUN_119__(Attacker, none))
	{
		// End:0x2C7
		if(Attacker.bPlayer)
		{
			PlayerAttackTime = Level.TimeSeconds;
			PlayerAttackedMe = Attacker;
		}
		// End:0x2D8
		if(__NFUN_129__(bDontUpdateLocation))
		{
			SaveAttackerData();
		}		
	}
	else
	{
		bNewAttacker = false;
	}
	return;
}
