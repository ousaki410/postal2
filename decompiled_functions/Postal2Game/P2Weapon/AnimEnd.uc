Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.Reloading.AnimEnd'
simulated function AnimEnd()
{
	local int Channel;

	// End:0x99
	if(bReloadableWeapon)
	{
		// End:0x71
		if(__NFUN_129__(P2AmmoInv(AmmoType).bInfinite))
		{
			TopUpAmount = __NFUN_249__(__NFUN_147__(int(default.ReloadCount), int(ReloadCount)), AmmoType.AmmoAmount);
			__NFUN_135__(ReloadCount, byte(TopUpAmount));
			P2AmmoInv(AmmoType).UseAmmoForShot(float(TopUpAmount));
		}
		// End:0x8A
		if(__NFUN_150__(int(Role), int(ROLE_Authority)))
		{
			ClientFinish();			
		}
		else
		{
			Finish();
		}
		CheckAnimating();		
	}
	else
	{
		super.AnimEnd(Channel);
	}
	return;
}
