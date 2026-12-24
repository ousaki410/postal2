// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.CowRocket.Flying.BeginState

function BeginState()
{
	// End:0x24
	if(PhysicsVolume.bWaterVolume)
	{
		Velocity = __NFUN_213__(0.6000000, Velocity);
	}
	__NFUN_264__(CatStartFlying, 1, 1.0000000, false, TransientSoundRadius, 1.0000000);
	__NFUN_280__(GetSoundDuration(CatStartFlying), false);
	__NFUN_259__('freefall');
	return;
}

// obj decompile PLFX.CowRocket.Flying.Explode

simulated function Explode()
{
	local @NULL HitLocation;

	// End:0xC3
	if(__NFUN_129__(bExploded))
	{
		// End:0xA9
		if(Class'Postal2Game.P2Player'.static.BloodMode())
		{
			Exp = __NFUN_278__(Class'FX.PawnExplosion',,, HitLocation);
			Exp.FitToNormal(HitNormal);
			usecoords = GetBoneCoords('Bip01 Head');
			__NFUN_278__(Class'AWEffects.CowHeadExplode',,, usecoords.Origin);
			newRot = Rotator(__NFUN_211__(HitNormal));
			newRot.Roll = int(__NFUN_171__(float(65536), __NFUN_195__()));
			__NFUN_278__(Class'Postal2Game.BloodMachineGunSplat', self,, HitLocation, newRot);			
		}
		else
		{
			__NFUN_278__(Class'FX.RocketSmokePuff',,, Location);
		}
		bExploded = true;
		__NFUN_279__();
	}
	return;
}

// obj decompile PLFX.CowRocket.Flying.Timer

simulated function Timer()
{
	__NFUN_264__(CatFlying, 1, 1.0000000, false, TransientSoundRadius, 1.0000000);
	__NFUN_280__(GetSoundDuration(CatFlying), false);
	return;
}

// obj decompile PLFX.CowRocket.PostBeginPlay

simulated function PostBeginPlay()
{
	local @NULL Dir;

	super(Actor).PostBeginPlay();
	Dir = Vector(Rotation);
	Velocity = __NFUN_213__(speed, Dir);
	return;
}
