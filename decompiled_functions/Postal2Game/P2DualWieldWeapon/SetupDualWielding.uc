Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2DualWieldWeapon.SetupDualWielding'
function SetupDualWielding()
{
	local @NULL LeftWeapDrawScale;

	// End:0x1C
	if(__NFUN_119__(LeftWeaponOverrideClass, none))
	{
		LeftWeapon = __NFUN_278__(LeftWeaponOverrideClass);		
	}
	else
	{
		LeftWeapon = __NFUN_278__(Class);
	}
	// End:0x1D8
	if(__NFUN_119__(LeftWeapon, none))
	{
		LeftWeapDrawScale = LeftWeapon.default.DrawScale3D;
		__NFUN_182__(LeftWeapDrawScale.X, float(-1));
		LeftWeapon.PlayerViewOffset = LeftWeaponViewOffset;
		// End:0x12E
		if(__NFUN_119__(LeftWeaponOverrideClass, none))
		{
			LeftWeaponAmmo = Ammunition(Instigator.FindInventoryType(LeftWeapon.AmmoName));
			// End:0x117
			if(__NFUN_130__(__NFUN_114__(LeftWeaponAmmo, none), __NFUN_119__(LeftWeapon.AmmoName, none)))
			{
				LeftWeaponAmmo = __NFUN_278__(LeftWeapon.AmmoName);
				// End:0x117
				if(__NFUN_119__(LeftWeaponAmmo, none))
				{
					Instigator.AddInventory(LeftWeaponAmmo);
					LeftWeaponAmmo.AmmoAmount = LeftWeapon.PickupAmmoCount;
				}
			}
			LeftWeapon.AmmoType = LeftWeaponAmmo;			
		}
		else
		{
			LeftWeapon.AmmoType = AmmoType;
		}
		// End:0x168
		if(LeftWeapon.bMeleeWeapon)
		{
			LeftWeapon.UseMeleeDist = PlayerMeleeDist;
		}
		LeftWeapon.SetDrawScale3D(LeftWeapDrawScale);
		LeftWeapon.__NFUN_272__(Instigator);
		LeftWeapon.ThirdPersonRelativeRotation.Roll = 32768;
		LeftWeapon.RightWeapon = self;
		__NFUN_182__(LeftWeapon.ShellSpeedY, float(-1));
		bAllowDualWielding = true;		
	}
	else
	{
		__NFUN_231__("ERROR: Unable to create LeftWeapon");
	}
	return;
}
