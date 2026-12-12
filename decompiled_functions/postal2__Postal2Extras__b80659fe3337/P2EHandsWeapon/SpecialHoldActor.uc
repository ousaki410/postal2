Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EHandsWeapon.SpecialHoldActor'
function SpecialHoldActor()
{
	local float k;

	// End:0xA4
	if(__NFUN_119__(P2Pawn(HeldActor), none))
	{
		// End:0x38
		if(__NFUN_177__(float(P2Pawn(HeldActor).Health), 0.0000000))
		{
			HoldActor();			
		}
		else
		{
			k = __NFUN_171__(RagdollSpringConstant, __NFUN_225__(__NFUN_216__(GetHoldLocation(), HeldActor.Location)));
			X = __NFUN_226__(__NFUN_216__(GetHoldLocation(), HeldActor.Location));
			HeldActor.KAddImpulse(__NFUN_213__(k, X), HeldActor.Location);
		}
	}
	// End:0xBA
	if(__NFUN_119__(P2Projectile(HeldActor), none))
	{
		HoldActor();
	}
	return;
}
