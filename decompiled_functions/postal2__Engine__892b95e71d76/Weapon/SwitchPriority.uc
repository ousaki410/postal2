Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.SwitchPriority'
simulated function SwitchPriority()
{
	local float ReturnValue;

	// End:0x1E
	if(__NFUN_129__(Instigator.IsHumanControlled()))
	{
		return RateSelf();		
	}
	else
	{
		// End:0x5D
		if(__NFUN_129__(AmmoType.HasAmmo()))
		{
			// End:0x54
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
			return float(default.AutoSwitchPriority);
		}
	}
	return;
}
