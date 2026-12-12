Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.HasAmmo'
simulated function HasAmmo()
{
	local bool ReturnValue;

	// End:0x64
	if(__NFUN_119__(AmmoType, none))
	{
		// End:0x51
		if(bReloadableWeapon)
		{
			return __NFUN_132__(__NFUN_132__(P2AmmoInv(AmmoType).bInfinite, __NFUN_151__(AmmoType.AmmoAmount, 0)), __NFUN_151__(int(ReloadCount), 0));			
		}
		else
		{
			return AmmoType.HasAmmo();
		}		
	}
	else
	{
		return false;
	}
	return;
}
