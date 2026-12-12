Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EHandsWeapon.ThrowActor'
function ThrowActor()
{
	local bool bDrop;

	// End:0xD0
	if(__NFUN_119__(KActor(HeldActor), none))
	{
		HeldActor.__NFUN_3970__(13);
		HeldActor.KWake();
		// End:0x6B
		if(__NFUN_129__(bDrop))
		{
			KActorThrowPolicy = HeldActorPolicy;
			KActorThrowTime = 0.0000000;
			KActorThrowDir = Vector(Rotation);
			KActor = KActor(HeldActor);
		}
		// End:0x91
		if(__NFUN_119__(KActorExplodable(HeldActor), none))
		{
			KActorExplodable(HeldActor).bReadyForImpact = true;
		}
		HeldActor.KAddImpulse(__NFUN_212__(__NFUN_212__(KActorThrowDir, ActorPolicies[HeldActorPolicy].ThrowVelocity), GetTossMult()), HeldActor.Location);		
	}
	else
	{
		HeldActor.__NFUN_3970__(2);
		// End:0x119
		if(__NFUN_129__(bDrop))
		{
			HeldActor.Velocity = __NFUN_212__(__NFUN_212__(Vector(Rotation), ActorPolicies[HeldActorPolicy].ThrowVelocity), GetTossMult());
		}
	}
	// End:0x14E
	if(__NFUN_129__(bDrop))
	{
		Instigator.__NFUN_264__(FireSound, 0, 1.0000000, true,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
	}
	TurnOffHint();
	return;
}
