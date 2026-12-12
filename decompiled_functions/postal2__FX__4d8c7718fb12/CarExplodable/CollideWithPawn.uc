Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.CarExplodable.CollideWithPawn'
function CollideWithPawn()
{
	local @NULL Other;

	usemag = __NFUN_225__(Velocity);
	// End:0xA3
	if(__NFUN_130__(__NFUN_130__(bCanHurtAgain, __NFUN_177__(usemag, float(50))), __NFUN_129__(Other.bPlayer)))
	{
		Other.TakeDamage(Other.Health, none, __NFUN_216__(Other.Location, __NFUN_213__(Other.CollisionHeight, __NFUN_226__(Velocity))), __NFUN_212__(Velocity, Mass), SmashingDamage);
		bCanHurtAgain = false;
		__NFUN_280__(0.5000000, false);
	}
	return;
}
