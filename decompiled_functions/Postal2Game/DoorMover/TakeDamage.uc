Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DoorMover.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x15D
	if(__NFUN_177__(Health, float(0)))
	{
		bAcceptsThisDamage = false;
		i = 0;
		J0x1C:

		// End:0x54 [Loop If]
		if(__NFUN_150__(i, DamagedBy.Length))
		{
			// End:0x4A
			if(__NFUN_258__(DamageType, DamagedBy[i]))
			{
				bAcceptsThisDamage = true;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x1C;
		}
		// End:0x82
		if(__NFUN_130__(__NFUN_114__(P2GameInfoSingle(Level.Game), none), __NFUN_129__(bTakeMpDamage)))
		{
			bAcceptsThisDamage = false;
		}
		// End:0x15D
		if(bAcceptsThisDamage)
		{
			__NFUN_185__(Health, float(Damage));
			// End:0x15D
			if(__NFUN_178__(Health, float(0)))
			{
				// End:0xE5
				if(__NFUN_119__(ExplodeEffect, none))
				{
					Chunks = __NFUN_278__(ExplodeEffect, self,, HitLocation, Rotation);
					FitTheEffect(Chunks, Damage, HitLocation, Momentum);
				}
				__NFUN_264__(ExplodeSound,, 1.0000000,, 1000.0000000, GetRandPitch());
				InvisDestroy();
				// End:0x15D
				if(__NFUN_119__(DestroyedMarkerMade, none))
				{
					ADanger = __NFUN_278__(DestroyedMarkerMade,,, HitLocation);
					ADanger.CreatorPawn = FPSPawn(instigatedBy);
					ADanger.OriginActor = self;
					ADanger.NotifyAndDie();
				}
			}
		}
	}
	// End:0x223
	if(__NFUN_129__(bHidden))
	{
		// End:0x223
		if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'), __NFUN_179__(float(Damage), DamageThreshold)))
		{
			userot = __NFUN_216__(Location, HitLocation);
			// End:0x223
			if(__NFUN_130__(__NFUN_130__(__NFUN_242__(PickMoverPathAndCheckLock(none, HitLocation, userot), true), __NFUN_119__(Bufferpoint, none)), WayIsClear()))
			{
				// End:0x20B
				if(__NFUN_150__(Damage, 150))
				{
					MoveTime = __NFUN_172__(default.MoveTime, float(2));
					MoveTime = __NFUN_174__(__NFUN_171__(float(__NFUN_145__(Damage, 150)), MoveTime), MoveTime);					
				}
				else
				{
					MoveTime = __NFUN_172__(default.MoveTime, float(2));
				}
				Bump(none);
			}
		}
	}
	return;
}
