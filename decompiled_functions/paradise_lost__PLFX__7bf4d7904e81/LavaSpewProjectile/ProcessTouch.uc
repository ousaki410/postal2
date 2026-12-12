Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.LavaSpewProjectile.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x3C
	if(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), __NFUN_119__(MyFire, none)))
	{
		P2Pawn(Other).SetOnFire(FPSPawn(Instigator), false);
	}
	super(Projectile).ProcessTouch(Other, HitLocation);
	return;
}
