Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EHandsWeapon.Tick'
function Tick()
{
	local float DeltaTime;

	super(Actor).Tick(DeltaTime);
	// End:0x3A
	if(HasHeldActor())
	{
		// End:0x31
		if(ActorPolicies[HeldActorPolicy].bSpecialHold)
		{
			SpecialHoldActor();			
		}
		else
		{
			HoldActor();
		}		
	}
	else
	{
		ResetHeldActor();
	}
	// End:0xB0
	if(__NFUN_119__(Ragdoll, none))
	{
		__NFUN_184__(RagdollThrowTime, DeltaTime);
		// End:0xA9
		if(__NFUN_176__(RagdollThrowTime, RagdollThrowDuration))
		{
			Ragdoll.KAddImpulse(__NFUN_212__(__NFUN_212__(__NFUN_212__(RagdollThrowDir, RagdollThrowVelocity), Ragdoll.Mass), DeltaTime), Ragdoll.Location);			
		}
		else
		{
			Ragdoll = none;
		}
	}
	// End:0x12B
	if(__NFUN_119__(KActor, none))
	{
		__NFUN_184__(KActorThrowTime, DeltaTime);
		// End:0x124
		if(__NFUN_176__(KActorThrowTime, KActorThrowDuration))
		{
			KActor.KAddImpulse(__NFUN_212__(__NFUN_212__(__NFUN_212__(KActorThrowDir, ActorPolicies[KActorThrowPolicy].ThrowVelocity), KActor.Mass), DeltaTime), KActor.Location);			
		}
		else
		{
			KActor = none;
		}
	}
	return;
}
