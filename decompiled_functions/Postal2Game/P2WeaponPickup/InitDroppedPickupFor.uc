Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponPickup.InitDroppedPickupFor'
function InitDroppedPickupFor()
{
	local @NULL Inv;

	super(Pickup).InitDroppedPickupFor(Inv);
	PrepForGrabbing();
	bAllowedToRespawn = false;
	RespawnTime = 0.0000000;
	// End:0x62
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(Level.Game.bIsSingleplayer)))
	{
		LifeSpan = 500.0000000;
	}
	// End:0xA8
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Instigator, none), __NFUN_119__(Instigator.Controller, none)), Instigator.Controller.bIsPlayer))
	{
		bPersistent = true;
	}
	DropperController = Instigator.Controller;
	bRecordAfterPickup = false;
	// End:0xD7
	if(__NFUN_129__(bForTransferOnly))
	{
		bAllowMovement = true;
	}
	pweap = P2Weapon(Inv);
	// End:0x3DF
	if(__NFUN_119__(pweap, none))
	{
		// End:0x158
		if(__NFUN_132__(__NFUN_130__(__NFUN_119__(P2Player(Instigator.Controller), none), P2Player(Instigator.Controller).UseGroupLimit()), __NFUN_130__(__NFUN_151__(int(pweap.ReloadCount), 0), bReloadableWeaponPickup)))
		{
			bAllowEmpty = true;
		}
		// End:0x3DC
		if(__NFUN_132__(__NFUN_132__(__NFUN_151__(P2AmmoInv(pweap.AmmoType).AmmoAmount, 0), P2AmmoInv(pweap.AmmoType).bInfinite), bAllowEmpty))
		{
			// End:0x212
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2Player(Instigator.Controller), none)), P2GameInfoSingle(Level.Game).GetPlayer().UseGroupLimit()))
			{
				bAmmoInUse = true;				
			}
			else
			{
				bAmmoInUse = false;
				thisinv = Instigator.Inventory;
				J0x22E:

				// End:0x2A9 [Loop If]
				if(__NFUN_119__(thisinv, none))
				{
					// End:0x292
					if(__NFUN_130__(__NFUN_130__(__NFUN_119__(thisinv, Inv), __NFUN_119__(Weapon(thisinv), none)), __NFUN_114__(Weapon(thisinv).AmmoType, P2Weapon(Inv).AmmoType)))
					{
						bAmmoInUse = true;
						// [Explicit Break]
						goto J0x2A9;
					}
					thisinv = thisinv.Inventory;
					// [Loop Continue]
					goto J0x22E;
				}
			}
			J0x2A9:

			// End:0x2C3
			if(bAmmoInUse)
			{
				AmmoGiveCount = 0;
				MPAmmoGiveCount = 0;				
			}
			else
			{
				// End:0x330
				if(__NFUN_132__(__NFUN_114__(P2AmmoInv(pweap.AmmoType), none), __NFUN_129__(P2AmmoInv(pweap.AmmoType).bInfinite)))
				{
					AmmoGiveCount = P2AmmoInv(pweap.AmmoType).AmmoAmount;
					MPAmmoGiveCount = AmmoGiveCount;					
				}
				else
				{
					AmmoGiveCount = int(__NFUN_174__(DeadNPCAmmoGiveRange.Min, float(__NFUN_167__(int(__NFUN_175__(DeadNPCAmmoGiveRange.Max, DeadNPCAmmoGiveRange.Min))))));
					MPAmmoGiveCount = AmmoGiveCount;
					// End:0x389
					if(bReloadableWeaponPickup)
					{
						SaveReloadCount = byte(AmmoGiveCount);
						bAmmoDroppedNPC = true;
					}
				}
			}
			// End:0x3C5
			if(__NFUN_130__(__NFUN_151__(int(pweap.ReloadCount), 0), __NFUN_129__(bAmmoDroppedNPC)))
			{
				SaveReloadCount = P2Weapon(Inv).ReloadCount;
			}
			bAmmoDropped = true;
			Inventory.__NFUN_279__();			
		}
		else
		{
			__NFUN_279__();
		}
	}
	Inventory = none;
	return;
}
