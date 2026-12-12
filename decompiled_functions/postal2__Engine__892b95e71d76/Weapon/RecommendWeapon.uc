Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.RecommendWeapon'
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
		rating = RateSelf();
		// End:0x80
		if(__NFUN_130__(__NFUN_130__(__NFUN_114__(self, Instigator.Weapon), __NFUN_119__(Instigator.Controller.Enemy, none)), AmmoType.HasAmmo()))
		{
			__NFUN_184__(rating, 0.2100000);
		}
		__NFUN_184__(rating, Instigator.Controller.WeaponPreference(self));
	}
	// End:0xF2
	if(__NFUN_119__(Inventory, none))
	{
		Recommended = Inventory.RecommendWeapon(oldRating);
		// End:0xF2
		if(__NFUN_130__(__NFUN_119__(Recommended, none), __NFUN_177__(oldRating, rating)))
		{
			rating = oldRating;
			return Recommended;
		}
	}
	return self;
	return;
}
