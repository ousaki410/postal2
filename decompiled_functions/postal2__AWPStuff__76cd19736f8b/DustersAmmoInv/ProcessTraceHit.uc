Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.DustersAmmoInv.ProcessTraceHit'
function ProcessTraceHit()
{
	local @NULL W;

	super.ProcessTraceHit(W, Other, HitLocation, HitNormal, X, Y, Z);
	// End:0x99
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(W.Class, Class'AWPStuff.DustersWeapon'), __NFUN_119__(Pawn(Other), none)), __NFUN_132__(__NFUN_114__(P2MoCapPawn(Other), none), __NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))))
	{
		P2BloodWeapon(W).DrewBlood();
	}
	return;
}
