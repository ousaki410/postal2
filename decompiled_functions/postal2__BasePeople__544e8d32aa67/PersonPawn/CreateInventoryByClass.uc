Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.CreateInventoryByClass'
function CreateInventoryByClass()
{
	local Class MakeMe;

	p2weapclass = Class<P2Weapon>(MakeMe);
	// End:0x167
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2weapclass, none), __NFUN_132__(P2GameInfo(Level.Game).InLiebermode(), P2GameInfo(Level.Game).InMeeleMode())), __NFUN_153__(int(p2weapclass.default.ViolenceRank), int(Class'Inventory.PistolWeapon'.default.ViolenceRank))), __NFUN_129__(bPlayer)), __NFUN_129__(bIgnoreDifficulty)))
	{
		bHasMelee = false;
		Inv = Inventory;
		J0xB3:

		// End:0x109 [Loop If]
		if(__NFUN_119__(Inv, none))
		{
			// End:0xF2
			if(__NFUN_130__(__NFUN_119__(P2Weapon(Inv), none), P2Weapon(Inv).bMeleeWeapon))
			{
				bHasMelee = true;
				// [Explicit Break]
				goto J0x109;
			}
			Inv = Inv.Inventory;
			// [Loop Continue]
			goto J0xB3;
		}
		J0x109:

		// End:0x117
		if(bHasMelee)
		{
			return none;			
		}
		else
		{
			// End:0x14F
			if(P2GameInfo(Level.Game).InMeeleMode())
			{
				return CreateInventory(RandomMeleeWeapons[__NFUN_167__(RandomMeleeWeapons.Length)]);				
			}
			else
			{
				return CreateInventory(RandomLieberWeapons[__NFUN_167__(RandomLieberWeapons.Length)]);
			}
		}		
	}
	else
	{
		UseClass = MakeMe;
	}
	return super(P2Pawn).CreateInventoryByClass(UseClass, CreatedNow, bIgnoreDifficulty);
	return;
}
