Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.Explosion.PostBeginPlay'
function PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	ForceLocation = Location;
	// End:0x29
	if(__NFUN_180__(ExplosionMagMP, float(0)))
	{
		ExplosionMagMP = ExplosionMag;
	}
	// End:0x41
	if(__NFUN_180__(ExplosionDamageMP, float(0)))
	{
		ExplosionDamageMP = ExplosionDamage;
	}
	// End:0x59
	if(__NFUN_180__(ExplosionRadiusMP, float(0)))
	{
		ExplosionRadiusMP = ExplosionRadius;
	}
	// End:0x8E
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
	{
		__NFUN_272__(none);
	}
	return;
}
