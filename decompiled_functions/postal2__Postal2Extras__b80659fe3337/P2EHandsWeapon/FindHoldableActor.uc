Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EHandsWeapon.FindHoldableActor'
function FindHoldableActor()
{
	local int ActorPolicyIndex;

	StartTrace = __NFUN_215__(Instigator.Location, Instigator.EyePosition());
	EndTrace = __NFUN_215__(StartTrace, __NFUN_212__(Vector(Rotation), ActorCheckDistance));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
	ActorPolicyIndex = GetPolicyIndex(Other);
	// End:0x126
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_153__(ActorPolicyIndex, 0)), IsHoldableWithEnhancedMode(ActorPolicyIndex, Other)), __NFUN_114__(KActorExplodable(Other), none)), __NFUN_132__(__NFUN_114__(KActor(Other), none), __NFUN_129__(IsConstrained(KActor(Other))))))
	{
		HeldActor = Other;
		HeldActorPolicy = ActorPolicyIndex;
		bShowHint1 = false;
		UpdateHudHints();
		// End:0x118
		if(ActorPolicies[HeldActorPolicy].bSpecialHold)
		{
			SpecialHoldPrep();			
		}
		else
		{
			HeldActor.__NFUN_3970__(6);
		}
	}
	return;
}
