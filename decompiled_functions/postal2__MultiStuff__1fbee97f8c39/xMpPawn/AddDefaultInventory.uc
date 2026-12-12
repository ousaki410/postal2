Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:570 Names Offset:64 Exports Count:242 Exports Offset:81079 Imports Count:412 Imports Offset:77399
GUID:082F2B314BF23459F6B366A67DFE0B03
Generations Count:1
Performing command: 'obj decompile MultiStuff.xMpPawn.AddDefaultInventory'
function AddDefaultInventory()
{
	local int i;

	// End:0x2BD
	if(__NFUN_129__(bGotDefaultInventory))
	{
		// End:0x28
		if(bShortSleeves)
		{
			thisinv = CreateInventoryByClass(Class'Inventory.HandsWeaponSS');			
		}
		else
		{
			thisinv = CreateInventoryByClass(Class'Inventory.HandsWeapon');
		}
		// End:0x209
		if(__NFUN_119__(DeathMatch(Level.Game), none))
		{
			i = 0;
			J0x59:

			// End:0x209 [Loop If]
			if(__NFUN_150__(i, DeathMatch(Level.Game).GameBaseEquipment.Length))
			{
				p2weapclass = Class<P2Weapon>(DeathMatch(Level.Game).GameBaseEquipment[i].WeapClass);
				// End:0x19F
				if(__NFUN_119__(p2weapclass, none))
				{
					PickupClass = Class<P2WeaponPickup>(p2weapclass.default.PickupClass);
					// End:0x11B
					if(__NFUN_130__(bShortSleeves, __NFUN_119__(PickupClass, none)))
					{
						p2shortclass = Class<P2Weapon>(PickupClass.default.ShortSleeveType);
						// End:0x11B
						if(__NFUN_119__(p2shortclass, none))
						{
							p2weapclass = p2shortclass;
						}
					}
					thisinv = CreateInventoryByClass(p2weapclass);
					// End:0x19C
					if(__NFUN_119__(FootWeapon(thisinv), none))
					{
						MyFoot = P2Weapon(thisinv);
						MyFoot.__NFUN_113__('Idle');
						MyFoot.bJustMade = false;
						// End:0x18C
						if(__NFUN_119__(Controller, none))
						{
							Controller.NotifyAddInventory(MyFoot);
						}
						ClientSetFoot(P2Weapon(thisinv));
					}
					// [Explicit Continue]
					goto J0x1FF;
				}
				// End:0x1FF
				if(__NFUN_119__(DeathMatch(Level.Game).GameBaseEquipment[i].WeapClass, none))
				{
					thisinv = CreateInventoryByClass(DeathMatch(Level.Game).GameBaseEquipment[i].WeapClass);
				}
				J0x1FF:

				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x59;
			}
		}
		thisinv = Inventory;
		J0x214:

		// End:0x2B5 [Loop If]
		if(__NFUN_119__(thisinv, none))
		{
			// End:0x285
			if(__NFUN_119__(P2Weapon(thisinv), none))
			{
				// End:0x26F
				if(__NFUN_119__(UrethraWeapon(thisinv), none))
				{
					MyUrethra = Weapon(thisinv);
					MyUrethra.GiveAmmo(self);
					ClientSetUrethra(P2Weapon(thisinv));
				}
				P2Weapon(thisinv).bJustMade = false;
			}
			thisinv = thisinv.Inventory;
			__NFUN_165__(Count);
			// End:0x2B2
			if(__NFUN_151__(Count, 5000))
			{
				// [Explicit Break]
				goto J0x2B5;
			}
			// [Loop Continue]
			goto J0x214;
		}
		J0x2B5:

		bGotDefaultInventory = true;
	}
	return;
}
