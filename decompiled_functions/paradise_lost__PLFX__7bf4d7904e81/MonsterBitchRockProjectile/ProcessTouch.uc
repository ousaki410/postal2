Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.MonsterBitchRockProjectile.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x51
	if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), bArmed))
	{
		Other.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);		
	}
	else
	{
		// End:0x80
		if(__NFUN_119__(P2Pawn(Other), none))
		{
			P2Pawn(Other).SetOnFire(FPSPawn(Instigator), false);
		}
	}
	super(Projectile).ProcessTouch(Other, HitLocation);
	return;
}
