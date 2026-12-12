Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0x8B
	if(bDervish)
	{
		SetAttacker(FPSPawn(instigatedBy));
		// End:0x69
		if(__NFUN_130__(__NFUN_119__(Pawn(EndGoal), none), __NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage'), __NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'))))
		{
			__NFUN_184__(MyPawn.Velocity.Z, float(500));
		}
		super(LambController).NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);		
	}
	else
	{
		super.NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
	}
	return;
}
