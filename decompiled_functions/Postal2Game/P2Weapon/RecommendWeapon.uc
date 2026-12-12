Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.RecommendWeapon'
simulated function RecommendWeapon()
{
	local float rating;

	// End:0x21
	if(Instigator.IsHumanControlled())
	{
		rating = SwitchPriority();		
	}
	else
	{
		// End:0xC7
		if(__NFUN_119__(Instigator.Controller, none))
		{
			rating = RateSelf();
			// End:0xA7
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(self, Instigator.Weapon), __NFUN_119__(Instigator.Controller.Enemy, none)), HasAmmo()), __NFUN_151__(int(ViolenceRank), 0)), __NFUN_129__(bMeleeWeapon)))
			{
				__NFUN_184__(rating, 0.2100000);
			}
			__NFUN_184__(rating, Instigator.Controller.WeaponPreference(self));
		}
	}
	// End:0x11E
	if(__NFUN_119__(Inventory, none))
	{
		Recommended = P2Weapon(Inventory.RecommendWeapon(oldRating));
		// End:0x11E
		if(__NFUN_130__(__NFUN_119__(Recommended, none), __NFUN_177__(oldRating, rating)))
		{
			rating = oldRating;
			return Recommended;
		}
	}
	return self;
	return;
}
