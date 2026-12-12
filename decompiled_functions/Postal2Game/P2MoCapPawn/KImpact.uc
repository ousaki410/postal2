Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.KImpact'
event KImpact()
{
	local @NULL Other;

	// End:0xED
	if(__NFUN_177__(Level.TimeSeconds, __NFUN_174__(LastBodyHitTime, TimeBetweenPainSounds)))
	{
		__NFUN_264__(BodyHitSounds[__NFUN_167__(BodyHitSounds.Length)], 2, 1.0000000,, 100.0000000, GetRandPitch());
		LastBodyHitTime = Level.TimeSeconds;
		checkpoint = __NFUN_216__(Location, __NFUN_213__(float(450), __NFUN_226__(impactNorm)));
		HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, Location, true);
		// End:0xED
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bStatic), Class'Postal2Game.P2Player'.static.BloodMode()), __NFUN_155__(int(MyRace), int(7))))
		{
			__NFUN_278__(Class'Postal2Game.BloodExplosionSplatMaker', self,, HitLocation, Rotator(HitNormal));
		}
	}
	return;
}
