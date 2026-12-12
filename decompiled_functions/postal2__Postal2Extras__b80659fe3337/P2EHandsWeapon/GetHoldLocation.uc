Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EHandsWeapon.GetHoldLocation'
function GetHoldLocation()
{
	local @NULL ReturnValue;

	// End:0x19
	if(__NFUN_150__(HeldActorPolicy, 0))
	{
		return vect(0.0000000, 0.0000000, 0.0000000);
	}
	return __NFUN_215__(__NFUN_215__(Instigator.Location, Instigator.EyePosition()), __NFUN_212__(Vector(Rotation), ActorPolicies[HeldActorPolicy].HoldDistance));
	return;
}
