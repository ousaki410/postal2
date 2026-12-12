Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MachineGunBulletAmmoInv.ProcessTraceHit'
function ProcessTraceHit()
{
	local @NULL W;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x45
	if(Other.bStatic)
	{
		__NFUN_278__(Class'FX.MachinegunBulletHitPack', W.Owner,, HitLocation, Rotator(HitNormal));		
	}
	else
	{
		Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, __NFUN_213__(MomentumHitMag, X), DamageTypeInflicted);
		// End:0x165
		if(__NFUN_119__(P2MoCapPawn(Other), none))
		{
			// End:0xD1
			if(__NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))
			{
				Other.__NFUN_264__(FleshHit[__NFUN_167__(4)], 2,,, FleshRad, GetRandPitch());				
			}
			else
			{
				// End:0x11B
				if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(7)))
				{
					Other.__NFUN_264__(BotHit[__NFUN_167__(BotHit.Length)], 2,,, FleshRad, GetRandPitch());					
				}
				else
				{
					// End:0x162
					if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(8)))
					{
						Other.__NFUN_264__(SkelHit[__NFUN_167__(SkelHit.Length)], 2,,, FleshRad, GetRandPitch());
					}
				}
			}			
		}
		else
		{
			// End:0x1D2
			if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Other, Owner)), __NFUN_119__(PeoplePart(Other), none)), __NFUN_119__(CowHeadProjectile(Other), none)))
			{
				Other.__NFUN_264__(FleshHit[__NFUN_167__(4)], 2,,, FleshRad, GetRandPitch());				
			}
			else
			{
				__NFUN_278__(Class'FX.BulletSparkPack', W.Owner,, HitLocation, Rotator(HitNormal));
			}
		}
	}
	return;
}
