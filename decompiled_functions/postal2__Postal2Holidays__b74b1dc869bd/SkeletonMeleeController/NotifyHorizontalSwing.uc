Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonMeleeController.NotifyHorizontalSwing'
function NotifyHorizontalSwing()
{
	local float SwingDamage;

	// End:0x14A
	foreach Pawn.__NFUN_312__(Class'Engine.Actor', RadiusActor, MeleeRange)
	{
		// End:0x149
		if(__NFUN_130__(__NFUN_114__(AWZombie(RadiusActor), none), IsInFacingAngle(RadiusActor, HSwingAngle)))
		{
			// End:0xA5
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn(RadiusActor), none), __NFUN_119__(Pawn(RadiusActor).Controller, none)), Pawn(RadiusActor).Controller.bIsPlayer))
			{
				SwingDamage = __NFUN_171__(HSwingDamage, MeleePlayerDamageMult);				
			}
			else
			{
				SwingDamage = HSwingDamage;
			}
			RadiusActor.TakeDamage(int(SwingDamage), Pawn, RadiusActor.Location, __NFUN_212__(__NFUN_226__(__NFUN_216__(RadiusActor.Location, Pawn.Location)), HSwingMomentum), MeleeDamageType);
			// End:0x149
			if(__NFUN_119__(Pawn(RadiusActor), none))
			{
				SendPawnFlying(Pawn(RadiusActor), HSwingFlyVel);
				// End:0x149
				if(__NFUN_119__(MeleeSkeleton, none))
				{
					MeleeSkeleton.PlayBodyHitSound(RadiusActor);
				}
			}
		}		
	}	
	// End:0x19A
	if(__NFUN_119__(MeleeSwingMarker, none))
	{
		MeleeSwingMarker.static.NotifyControllersStatic(Level, MeleeSwingMarker, FPSPawn(Pawn), Pawn, MeleeSwingMarker.default.CollisionRadius, Pawn.Location);
	}
	return;
}
