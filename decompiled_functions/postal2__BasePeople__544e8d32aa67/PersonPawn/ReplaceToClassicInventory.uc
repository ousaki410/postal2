Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.ReplaceToClassicInventory'
function ReplaceToClassicInventory()
{
	local int i;

	xManager = P2GameInfoSingle(Level.Game).xManager;
	i = 0;
	J0x29:

	// End:0x300 [Loop If]
	if(__NFUN_150__(i, BaseEquipment.Length))
	{
		// End:0x193
		if(__NFUN_119__(BaseEquipment[i].WeaponClass, none))
		{
			// End:0x193
			if(__NFUN_155__(P2GameInfoSingle(Level.Game).ClassicModeReplace.Length, 0))
			{
				j = 0;
				J0x79:

				// End:0x193 [Loop If]
				if(__NFUN_150__(j, P2GameInfoSingle(Level.Game).ClassicModeReplace.Length))
				{
					p2weapclass = Class<P2Weapon>(DynamicLoadObject(P2GameInfoSingle(Level.Game).ClassicModeReplace[j].OldClass, Class'Core.Class'));
					// End:0x189
					if(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2weapclass, none), __NFUN_114__(p2weapclass, BaseEquipment[i].WeaponClass)), __NFUN_129__(xManager.IsException(P2GameInfoSingle(Level.Game).ClassicModeReplace[j].OldClass))))
					{
						BaseEquipment[i].WeaponClass = Class<P2Weapon>(DynamicLoadObject(P2GameInfoSingle(Level.Game).ClassicModeReplace[j].NewClass, Class'Core.Class'));
					}
					__NFUN_165__(j);
					// [Loop Continue]
					goto J0x79;
				}
			}
		}
		// End:0x2F6
		if(__NFUN_132__(__NFUN_130__(xManager.bAlwaysOGWeapons, xManager.bNoAWWeaponsRG), __NFUN_130__(P2GameInfoSingle(Level.Game).InClassicMode(), xManager.bNoAWWeapons)))
		{
			AWweapclass[0] = Class<P2Weapon>(DynamicLoadObject("AWInventory.MacheteWeapon", Class'Core.Class'));
			AWweapclass[1] = Class<P2Weapon>(DynamicLoadObject("AWInventory.SledgeWeapon", Class'Core.Class'));
			AWweapclass[2] = Class<P2Weapon>(DynamicLoadObject("AWInventory.ScytheWeapon", Class'Core.Class'));
			// End:0x2F6
			if(__NFUN_132__(__NFUN_132__(__NFUN_114__(BaseEquipment[i].WeaponClass, AWweapclass[0]), __NFUN_114__(BaseEquipment[i].WeaponClass, AWweapclass[1])), __NFUN_114__(BaseEquipment[i].WeaponClass, AWweapclass[2])))
			{
				BaseEquipment[i].WeaponClass = Class'Inventory.ShovelWeapon';
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x29;
	}
	return;
}
