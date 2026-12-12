Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EHandsWeapon.SpecialThrowActor'
function SpecialThrowActor()
{
	local bool bDrop;

	// End:0x9B
	if(__NFUN_119__(P2Pawn(HeldActor), none))
	{
		// End:0x3E
		if(__NFUN_177__(float(P2Pawn(HeldActor).Health), 0.0000000))
		{
			ThrowActor(bDrop);			
		}
		else
		{
			// End:0x9B
			if(__NFUN_129__(bDrop))
			{
				Ragdoll = P2Pawn(HeldActor);
				RagdollThrowDir = Vector(Rotation);
				RagdollThrowTime = 0.0000000;
				Instigator.__NFUN_264__(FireSound, 0, 1.0000000, true,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
			}
		}
	}
	// End:0x129
	if(__NFUN_119__(PeoplePart(HeldActor), none))
	{
		// End:0xD8
		if(bDrop)
		{
			PeoplePart(HeldActor).GiveMomentum(vect(0.0000000, 0.0000000, 0.0000000));			
		}
		else
		{
			PeoplePart(HeldActor).GiveMomentum(vect(0.0000000, 0.0000000, 0.0000000));
			HeldActor.Velocity = __NFUN_212__(__NFUN_212__(Vector(Rotation), ActorPolicies[HeldActorPolicy].ThrowVelocity), GetTossMult());
		}
	}
	// End:0x1BE
	if(__NFUN_119__(GrenadeProjectile(HeldActor), none))
	{
		HeldActor.__NFUN_3970__(6);
		GrenadeProjectile(HeldActor).bBounce = true;
		GrenadeProjectile(HeldActor).MakeSmokeTrail();
		HeldActor.Acceleration = HeldActor.default.Acceleration;
		HeldActor.Velocity = __NFUN_212__(__NFUN_212__(Vector(Rotation), ActorPolicies[HeldActorPolicy].ThrowVelocity), GetTossMult());
	}
	// End:0x270
	if(__NFUN_119__(LauncherSeekingProjectileTrad(HeldActor), none))
	{
		LauncherSeekingProjectileTrad(HeldActor).SeekingAccelerationMag = 0.0000000;
		LauncherSeekingProjectileTrad(HeldActor).GravAccZ = 0.0000000;
		LauncherSeekingProjectileTrad(HeldActor).BounceMax = 0;
		HeldActor.__NFUN_3970__(6);
		HeldActor.Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
		HeldActor.Velocity = __NFUN_212__(__NFUN_212__(Vector(Rotation), ActorPolicies[HeldActorPolicy].ThrowVelocity), GetTossMult());
	}
	HeldActor.Instigator = Instigator;
	TurnOffHint();
	return;
}
