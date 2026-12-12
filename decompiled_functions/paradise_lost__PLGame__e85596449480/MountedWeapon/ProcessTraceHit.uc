Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeapon.ProcessTraceHit'
function ProcessTraceHit()
{
	local int Mode;

	// End:0x1A
	if(__NFUN_132__(__NFUN_114__(Other, none), __NFUN_114__(MountedWeaponUser, none)))
	{
		return;
	}
	// End:0x3C
	if(bNPCMountedWeaponUser)
	{
		WeaponDamage = FiringModes[Mode].NPCDamageAmount;		
	}
	else
	{
		WeaponDamage = FiringModes[Mode].DamageAmount;
	}
	// End:0x8F
	if(__NFUN_130__(Other.bStatic, __NFUN_119__(BulletHitPack, none)))
	{
		BulletHitPack.SpawnImpactEffects(HitLocation, Rotator(HitNormal));		
	}
	else
	{
		Other.TakeDamage(int(WeaponDamage), MountedWeaponUser, HitLocation, __NFUN_213__(FiringModes[Mode].Momentum, X), FiringModes[Mode].DamageType);
		// End:0x141
		if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Other, Owner)), __NFUN_119__(PeoplePart(Other), none)), __NFUN_119__(CowHeadProjectile(Other), none)))
		{
			Other.__NFUN_264__(FleshHitSounds[__NFUN_167__(FleshHitSounds.Length)], 2,,, 200.0000000);			
		}
		else
		{
			// End:0x167
			if(__NFUN_119__(BulletHitPack, none))
			{
				BulletHitPack.SpawnImpactEffects(HitLocation, Rotator(HitNormal));
			}
		}
	}
	return;
}
