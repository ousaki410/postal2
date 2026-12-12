Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.DiveKickEnd.BeginState'
function BeginState()
{
	local float LandingTime;

	LogDebug("Entered DiveKickEnd state...");
	Focus = PostalDude;
	// End:0x95
	if(bUseSuperAttacks)
	{
		LandingTime = DiveKickAttacks[1].LandingTime;
		DiveKickDamage = DiveKickAttacks[1].Damage;
		DiveKickRadius = DiveKickAttacks[1].Radius;
		DiveKickFlyVel = DiveKickAttacks[1].FlyVelocity;
		DiveKickDamageType = DiveKickAttacks[1].DamageType;		
	}
	else
	{
		LandingTime = DiveKickAttacks[0].LandingTime;
		DiveKickDamage = DiveKickAttacks[0].Damage;
		DiveKickRadius = DiveKickAttacks[0].Radius;
		DiveKickFlyVel = DiveKickAttacks[0].FlyVelocity;
		DiveKickDamageType = DiveKickAttacks[0].DamageType;
	}
	// End:0x16F
	if(__NFUN_129__(bDiveKickWallHit))
	{
		// End:0x13D
		foreach __NFUN_312__(Class'Engine.Pawn', Victim, DiveKickRadius, Pawn.Location)
		{
			// End:0x13C
			if(__NFUN_119__(Victim, Pawn))
			{
				SendPawnFlying(Victim, DiveKickFlyVel);
			}			
		}		
		Pawn.HurtRadius(DiveKickDamage, DiveKickRadius, DiveKickDamageType, 0.0000000, Pawn.Location);
	}
	// End:0x198
	if(__NFUN_119__(DiveKickLandingSound, none))
	{
		Pawn.__NFUN_264__(DiveKickLandingSound, 2, 1.0000000, false, 300.0000000);
	}
	AddTimer(LandingTime, 'DiveKickLandingFinished', false);
	AddTimer(DiveKickLandingAnimDelay, 'PlayDiveKickLandingAnim', false);
	// End:0x1E4
	if(__NFUN_119__(DiveKickLandEmitter, none))
	{
		__NFUN_278__(DiveKickLandEmitter,,, __NFUN_215__(Pawn.Location, DiveKickLandEmitterOffset));
	}
	return;
}
