Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.ServerAltFire'
function ServerAltFire()
{
	// End:0x3F
	if(__NFUN_114__(AmmoType, none))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__("WARNING ", string(self)), " HAS NO AMMO!!!"));
		GiveAmmo(Pawn(Owner));
	}
	// End:0x9F
	if(__NFUN_130__(HasAmmo(), bUsesAltFire))
	{
		bAltFiring = true;
		__NFUN_113__('NormalFire');
		__NFUN_140__(ReloadCount);
		// End:0x93
		if(AmmoType.bInstantHit)
		{
			TraceAltFire(TraceAccuracy, 0.0000000, 0.0000000);			
		}
		else
		{
			ProjectileAltFire();
		}
		LocalAltFire();
	}
	return;
}
