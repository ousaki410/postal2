Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.ServerChangedWeapon'
function ServerChangedWeapon()
{
	local @NULL OldWeapon;

	// End:0x2A
	if(__NFUN_119__(OldWeapon, none))
	{
		OldWeapon.SetDefaultDisplayProperties();
		OldWeapon.DetachFromPawn(self);
	}
	Weapon = W;
	// End:0x42
	if(__NFUN_114__(Weapon, none))
	{
		return;
	}
	// End:0x5D
	if(__NFUN_119__(Weapon, none))
	{
		Weapon.AttachToPawn(self);
	}
	Weapon.SetRelativeLocation(Weapon.default.RelativeLocation);
	Weapon.SetRelativeRotation(Weapon.default.RelativeRotation);
	Inventory.OwnerEvent('ChangedWeapon');
	// End:0x13E
	if(__NFUN_114__(OldWeapon, Weapon))
	{
		// End:0x13B
		if(Weapon.__NFUN_281__('DownWeapon'))
		{
			Weapon.BringUp();
			DualWeap = P2DualWieldWeapon(Weapon);
			// End:0x13B
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(DualWeap, none), DualWeap.bDualWielding), __NFUN_119__(DualWeap.LeftWeapon, none)))
			{
				DualWeap.LeftWeapon.AttachToPawn(self);
			}
		}		
	}
	else
	{
		// End:0x170
		if(__NFUN_130__(__NFUN_119__(OldWeapon, none), __NFUN_129__(Weapon.__NFUN_281__('DownWeapon'))))
		{
			OldWeapon.PutDown();
		}
		// End:0x1A5
		if(__NFUN_119__(Level.Game, none))
		{
			__NFUN_512__(__NFUN_171__(0.1000000, Level.Game.GameDifficulty));
		}
		PlayWeaponSwitch(W);
		Weapon.BringUp();
		DualWeap = P2DualWieldWeapon(Weapon);
		// End:0x21D
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(DualWeap, none), DualWeap.bDualWielding), __NFUN_119__(DualWeap.LeftWeapon, none)))
		{
			DualWeap.LeftWeapon.AttachToPawn(self);
		}
	}
	// End:0x248
	if(__NFUN_151__(int(P2Weapon(Weapon).ViolenceRank), 0))
	{
		SetMood(2, 1.0000000);		
	}
	else
	{
		SetMood(0, 1.0000000);
	}
	return;
}
