Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CatController.Touch'
event Touch()
{
	local @NULL Other;

	otherpawn = P2Pawn(Other);
	// End:0x44E
	if(__NFUN_151__(MyPawn.Health, 0))
	{
		// End:0x39A
		if(__NFUN_119__(otherpawn, none))
		{
			// End:0x26D
			if(otherpawn.bPlayer)
			{
				Copy = GetThisInv(otherpawn, int(Class'Inventory.catinv'.default.InventoryGroup), int(Class'Inventory.catinv'.default.GroupOffset));
				// End:0xA5
				if(__NFUN_151__(MyPawn.Skins.Length, 0))
				{
					usedskin = Texture(MyPawn.Skins[0]);					
				}
				else
				{
					return;
				}
				// End:0xCA
				if(__NFUN_119__(Copy, none))
				{
					Copy.AddAmount(1, usedskin);					
				}
				else
				{
					Copy = __NFUN_278__(InventoryGiveClass, otherpawn,,, rot(0, 0, 0));
					Copy.AddAmount(1, usedskin);
					Copy.GiveTo(otherpawn);
				}
				otherpawn.__NFUN_264__(PickupSound,, 2.0000000);
				// End:0x18A
				if(__NFUN_119__(PlayerController(otherpawn.Controller), none))
				{
					PlayerController(otherpawn.Controller).ReceiveLocalizedMessage(InventoryGiveClass.default.PickupClass.default.MessageClass, 0, none, none, InventoryGiveClass.default.PickupClass);
				}
				// End:0x227
				if(__NFUN_132__(__NFUN_132__(__NFUN_114__(otherpawn.SelectedItem, none), __NFUN_114__(PlayerController(otherpawn.Controller), none)), __NFUN_129__(PlayerController(otherpawn.Controller).bNeverSwitchItemOnPickup)))
				{
					otherpawn.SelectedItem = Copy;
					// End:0x227
					if(__NFUN_119__(P2Player(otherpawn.Controller), none))
					{
						P2Player(otherpawn.Controller).InvChanged();
					}
				}
				checkg = FPSGameInfo(Level.Game);
				checkg.RemovePawn(MyPawn);
				MyPawn.__NFUN_279__();
				MyPawn = none;
				__NFUN_279__();				
			}
			else
			{
				// End:0x378
				if(__NFUN_130__(__NFUN_119__(otherpawn.Controller, none), __NFUN_151__(otherpawn.Health, 0)))
				{
					// End:0x378
					if(__NFUN_119__(PersonController(otherpawn.Controller), none))
					{
						// End:0x311
						if(__NFUN_130__(__NFUN_178__(__NFUN_195__(), 0.1600000), __NFUN_132__(otherpawn.__NFUN_303__('cop'), otherpawn.__NFUN_303__('AuthorityFigure'))))
						{
							otherpawn.Say(otherpawn.myDialog.lHateCat);							
						}
						else
						{
							// End:0x378
							if(__NFUN_178__(__NFUN_195__(), 0.1600000))
							{
								// End:0x352
								if(__NFUN_178__(__NFUN_195__(), 0.5000000))
								{
									otherpawn.Say(otherpawn.myDialog.lCallCat);									
								}
								else
								{
									otherpawn.Say(otherpawn.myDialog.lHateCat);
								}
							}
						}
					}
				}
				DangerPos = otherpawn.Location;
				GotoStateSave('RunAway');
			}			
		}
		else
		{
			// End:0x3F3
			if(__NFUN_119__(AnimalPawn(Other), none))
			{
				anpawn = AnimalPawn(Other);
				// End:0x3F0
				if(__NFUN_119__(ElephantController(anpawn.Controller), none))
				{
					anpawn.Controller.Bump(MyPawn);
				}				
			}
			else
			{
				// End:0x44E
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
