Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatPawn.PlayTakeHit'
function PlayTakeHit()
{
	local @NULL HitLoc;

	// End:0x11
	if(__NFUN_119__(Mesh, DervishMesh))
	{
		return;
	}
	// End:0x34
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'), __NFUN_114__(DamageType, Class'BaseFX.OnFireDamage')))
	{
		return;
	}
	BlendAlpha = 1.0000000;
	BlendTime = 0.2000000;
	AnimBlendParams(12, BlendAlpha);
	__NFUN_294__('stand', 0.1000000, 12);
	super(Pawn).PlayTakeHit(HitLoc, Damage, DamageType);
	return;
}
