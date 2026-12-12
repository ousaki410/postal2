Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:281 Names Offset:64 Exports Count:98 Exports Offset:32794 Imports Count:166 Imports Offset:31327
GUID:6B0DB2D945E09F9F2BBD13987A2BFE8B
Generations Count:1
Performing command: 'obj decompile P2R.CarExplodable_Taxi.CollideWithPawn'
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
