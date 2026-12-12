Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.PistolWeapon.NormalFire.ServerFire'
function ServerFire()
{
	// End:0xB3
	if(__NFUN_130__(FPSPawn(Instigator).bPlayer, bCanFireAgain))
	{
		// End:0x61
		if(__NFUN_114__(AmmoType, none))
		{
			__NFUN_231__(__NFUN_112__(__NFUN_112__("WARNING ", string(self)), " HAS NO AMMO!!!"));
			GiveAmmo(Pawn(Owner));
		}
		// End:0xB0
		if(AmmoType.HasAmmo())
		{
			__NFUN_113__('NormalFire');
			// End:0xA4
			if(AmmoType.bInstantHit)
			{
				TraceFire(TraceAccuracy, 0.0000000, 0.0000000);				
			}
			else
			{
				ProjectileFire();
			}
			LocalFire();
		}		
	}
	else
	{
		super.ServerFire();
	}
	return;
}
