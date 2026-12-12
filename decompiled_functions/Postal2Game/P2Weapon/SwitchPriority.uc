Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.SwitchPriority'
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
		// End:0x7B
		if(__NFUN_130__(__NFUN_129__(bJustMade), __NFUN_130__(__NFUN_119__(AmmoType, none), __NFUN_129__(HasAmmo()))))
		{
			// End:0x72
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
			return float(AutoSwitchPriority);
		}
	}
	return;
}
