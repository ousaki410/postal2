Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MatchesWeapon.SwitchPriority'
simulated function SwitchPriority()
{
	local float ReturnValue;

	// End:0x2B
	if(__NFUN_130__(__NFUN_119__(Instigator, none), __NFUN_129__(Instigator.IsHumanControlled())))
	{
		return RateSelf();		
	}
	else
	{
		// End:0x84
		if(__NFUN_130__(__NFUN_129__(bJustMade), __NFUN_130__(__NFUN_119__(AmmoType, none), __NFUN_129__(AmmoType.HasAmmo()))))
		{
			// End:0x7B
			if(__NFUN_114__(Pawn(Owner).Weapon, self))
			{
				return -0.5000000;				
			}
			else
			{
				return -1.0000000;
			}			
		}
		else
		{
			// End:0xCD
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Instigator, none), __NFUN_119__(Instigator.Weapon, none)), Instigator.Weapon.__NFUN_303__('GasCanWeapon')))
			{
				return 1000.0000000;				
			}
			else
			{
				return float(default.AutoSwitchPriority);
			}
		}
	}
	return;
}
