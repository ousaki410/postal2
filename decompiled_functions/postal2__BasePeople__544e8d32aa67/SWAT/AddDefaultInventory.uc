Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.SWAT.AddDefaultInventory'
function AddDefaultInventory()
{
	// End:0x102
	if(__NFUN_129__(bGotDefaultInventory))
	{
		// End:0x102
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(P2GameInfoSingle(Level.Game).InClassicMode()), __NFUN_129__(P2GameInfo(Level.Game).InLiebermode())), __NFUN_129__(NoWeaponReplacement)))
		{
			CloseWeaponIndex = 0;
			FarWeaponIndex = 1;
			// End:0xB8
			if(__NFUN_114__(BaseEquipment[0].WeaponClass, Class'Inventory.MachineGunWeapon'))
			{
				BaseEquipment[0].WeaponClass = Class<P2Weapon>(DynamicLoadObject("EDStuff.MP5Weapon_NPC", Class'Core.Class'));
			}
			// End:0x102
			if(__NFUN_114__(BaseEquipment[1].WeaponClass, Class'Inventory.PistolWeapon'))
			{
				BaseEquipment[1].WeaponClass = Class<P2Weapon>(DynamicLoadObject("EDStuff.GSelectWeapon", Class'Core.Class'));
			}
		}
	}
	super(AWPerson).AddDefaultInventory();
	return;
}
