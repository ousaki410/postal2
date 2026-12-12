Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.CheckToTransferPlayerInventory'
function CheckToTransferPlayerInventory()
{
	local @NULL powerpick;

	p2p = GetPlayer();
	usepawn = p2p.MyPawn;
	// End:0x76
	if(__NFUN_114__(usepawn, none))
	{
		// End:0x75
		foreach __NFUN_304__(Class'Postal2Game.P2Pawn', temppawn)
		{
			// End:0x74
			if(temppawn.bPlayer)
			{
				p2p = P2Player(temppawn.Controller);
				usepawn = temppawn;
				// End:0x75
				break;
			}			
		}		
	}
	// End:0xED
	if(__NFUN_129__(TheGameState.bTakePlayerInventory))
	{
		// End:0xB9
		foreach __NFUN_313__(Class'Postal2Game.P2PowerupPickup', powerpick)
		{
			// End:0xB8
			if(powerpick.bForTransferOnly)
			{
				powerpick.__NFUN_279__();
			}			
		}		
		// End:0xE9
		foreach __NFUN_313__(Class'Postal2Game.P2WeaponPickup', weappick)
		{
			// End:0xE8
			if(weappick.bForTransferOnly)
			{
				weappick.__NFUN_279__();
			}			
		}				
	}
	else
	{
		// End:0x1D7
		foreach __NFUN_313__(Class'Postal2Game.P2PowerupPickup', powerpick)
		{
			// End:0x1D6
			if(powerpick.bForTransferOnly)
			{
				powerinv = P2PowerupInv(usepawn.FindInventoryType(powerpick.InventoryType));
				// End:0x1CA
				if(__NFUN_119__(powerinv, none))
				{
					powerinv.bThrowIndividually = false;
					powerpick.InitDroppedPickupFor(powerinv);
					powerpick.bPersistent = true;
					powerinv.DetachFromPawn(powerinv.Instigator);
					usepawn.DeleteInventory(powerinv);
					// End:0x1C7
					if(powerpick.bDestroyAfterTransfer)
					{
						powerpick.__NFUN_279__();
					}
					// End:0x1D6
					continue;
				}
				powerpick.__NFUN_279__();
			}			
		}		
		// End:0x306
		foreach __NFUN_313__(Class'Postal2Game.P2WeaponPickup', weappick)
		{
			// End:0x305
			if(weappick.bForTransferOnly)
			{
				weapinv = P2Weapon(usepawn.FindInventoryType(weappick.InventoryType));
				// End:0x2F9
				if(__NFUN_119__(weapinv, none))
				{
					weappick.InitDroppedPickupFor(weapinv);
					weappick.bPersistent = true;
					weapinv.AmmoType.DetachFromPawn(weapinv.Instigator);
					weapinv.AmmoType.Instigator.DeleteInventory(weapinv.AmmoType);
					weapinv.DetachFromPawn(weapinv.Instigator);
					usepawn.DeleteInventory(weapinv);
					// End:0x2F6
					if(weappick.bDestroyAfterTransfer)
					{
						weappick.__NFUN_279__();
					}
					// End:0x305
					continue;
				}
				weappick.__NFUN_279__();
			}			
		}		
		p2p.CheckInventoryAfterItsTaken();
		usepawn.Armor = 0.0000000;
		// End:0x368
		if(__NFUN_119__(p2p, none))
		{
			p2p.ResetHandsToggle();
			// End:0x368
			if(__NFUN_119__(p2p.MyPawn, none))
			{
				p2p.SwitchToHands(true);
			}
		}
		TheGameState.bTakePlayerInventory = false;
	}
	// End:0x4E1
	if(__NFUN_119__(usepawn, none))
	{
		Robber = RobbedInv(usepawn.FindInventoryType(Class'Postal2Game.RobbedInv'));
		// End:0x440
		foreach __NFUN_313__(Class'Postal2Game.P2PowerupPickup', powerpick)
		{
			// End:0x43F
			if(powerpick.bForRobberyOnly)
			{
				bFound = false;
				// End:0x428
				if(__NFUN_119__(Robber, none))
				{
					Amount = Robber.ReturnThisItem(powerpick.InventoryType);
					// End:0x428
					if(__NFUN_181__(Amount, float(-1)))
					{
						bFound = true;
						powerpick.AmountToAdd = Amount;
					}
				}
				// End:0x43F
				if(__NFUN_129__(bFound))
				{
					powerpick.__NFUN_279__();
				}
			}			
		}		
		// End:0x4E0
		foreach __NFUN_313__(Class'Postal2Game.P2WeaponPickup', weappick)
		{
			// End:0x4DF
			if(weappick.bForRobberyOnly)
			{
				bFound = false;
				// End:0x4C8
				if(__NFUN_119__(Robber, none))
				{
					Amount = Robber.ReturnThisItem(weappick.InventoryType);
					// End:0x4C8
					if(__NFUN_181__(Amount, float(-1)))
					{
						bFound = true;
						weappick.AmmoGiveCount = int(Amount);
					}
				}
				// End:0x4DF
				if(__NFUN_129__(bFound))
				{
					weappick.__NFUN_279__();
				}
			}			
		}		
	}
	return;
}
