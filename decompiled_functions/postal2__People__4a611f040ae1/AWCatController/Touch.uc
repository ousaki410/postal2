Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.Touch'
event Touch()
{
	local @NULL Other;

	otherpawn = P2Pawn(Other);
	// End:0x4AA
	if(__NFUN_151__(MyPawn.Health, 0))
	{
		// End:0x3F6
		if(__NFUN_119__(otherpawn, none))
		{
			// End:0x31A
			if(__NFUN_130__(otherpawn.bPlayer, __NFUN_129__(otherpawn.bCannotPickupCats)))
			{
				Copy = GetThisInv(otherpawn, int(InventoryGiveClass.default.InventoryGroup), int(InventoryGiveClass.default.GroupOffset));
				// End:0xBB
				if(__NFUN_151__(MyPawn.Skins.Length, 0))
				{
					usedskin = Texture(MyPawn.Skins[0]);					
				}
				else
				{
					return;
				}
				// End:0xD9
				if(MyPawn.bHighOnCatnip)
				{
					IsTainted = 1;					
				}
				else
				{
					IsTainted = 0;
				}
				// End:0x109
				if(__NFUN_119__(Copy, none))
				{
					Copy.AddAmount(1, usedskin,, IsTainted);					
				}
				else
				{
					Copy = __NFUN_278__(InventoryGiveClass, otherpawn,,, rot(0, 0, 0));
					Copy.AddAmount(1, usedskin,, IsTainted);
					Copy.GiveTo(otherpawn);
				}
				otherpawn.__NFUN_264__(PickupSound,, 2.0000000);
				// End:0x1CF
				if(__NFUN_119__(PlayerController(otherpawn.Controller), none))
				{
					PlayerController(otherpawn.Controller).ReceiveLocalizedMessage(InventoryGiveClass.default.PickupClass.default.MessageClass, 0, none, none, InventoryGiveClass.default.PickupClass);
				}
				// End:0x26C
				if(__NFUN_132__(__NFUN_132__(__NFUN_114__(otherpawn.SelectedItem, none), __NFUN_114__(PlayerController(otherpawn.Controller), none)), __NFUN_129__(PlayerController(otherpawn.Controller).bNeverSwitchItemOnPickup)))
				{
					otherpawn.SelectedItem = Copy;
					// End:0x26C
					if(__NFUN_119__(P2Player(otherpawn.Controller), none))
					{
						P2Player(otherpawn.Controller).InvChanged();
					}
				}
				// End:0x2D4
				if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)))
				{
					P2GameInfoSingle(Level.Game).TheGameState.AddPersistentPawn(MyPawn);
				}
				checkg = FPSGameInfo(Level.Game);
				checkg.RemovePawn(MyPawn);
				MyPawn.__NFUN_279__();
				MyPawn = none;
				__NFUN_279__();				
			}
			else
			{
				// End:0x3D4
				if(__NFUN_130__(__NFUN_119__(otherpawn.Controller, none), __NFUN_151__(otherpawn.Health, 0)))
				{
					// End:0x3D4
					if(__NFUN_119__(PersonController(otherpawn.Controller), none))
					{
						// End:0x3D4
						if(__NFUN_178__(__NFUN_195__(), 0.1600000))
						{
							// End:0x3AE
							if(__NFUN_154__(P2GameInfo(Level.Game).LogDialog, 1))
							{
								__NFUN_231__(__NFUN_112__(string(otherpawn), " says here kitty kitty"));
							}
							otherpawn.Say(otherpawn.myDialog.lCallCat);
						}
					}
				}
				DangerPos = otherpawn.Location;
				GotoStateSave('RunAway');
			}			
		}
		else
		{
			// End:0x44F
			if(__NFUN_119__(AnimalPawn(Other), none))
			{
				anpawn = AnimalPawn(Other);
				// End:0x44C
				if(__NFUN_119__(ElephantController(anpawn.Controller), none))
				{
					anpawn.Controller.Bump(MyPawn);
				}				
			}
			else
			{
				// End:0x4AA
				if(__NFUN_130__(__NFUN_132__(__NFUN_119__(Projectile(Other), none), __NFUN_119__(Pickup(Other), none)), __NFUN_177__(__NFUN_225__(Other.Velocity), float(0))))
				{
					DangerPos = Other.Location;
					GotoStateSave('RunAwayFromToucher');
				}
			}
		}
	}
	return;
}
