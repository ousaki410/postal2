Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.StumpBlood.MakeBloodSplat'
function MakeBloodSplat()
{
	local @NULL HitNormal;

	// End:0x1B
	if(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)))
	{
		return;
	}
	Dir = __NFUN_215__(Vector(Rotation), __NFUN_213__(0.1000000, __NFUN_252__()));
	// End:0x58
	if(__NFUN_176__(Dir.Z, 0.7000000))
	{
		__NFUN_185__(Dir.Z, 0.4000000);
	}
	endpt = __NFUN_215__(__NFUN_213__(float(250), Dir), Location);
	HitActor = __NFUN_277__(HitLocation, HitNormal, endpt, Location, true);
	// End:0xC3
	if(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bWorldGeometry))
	{
		__NFUN_278__(Class'Postal2Game.BloodDripSplatMaker', self,, HitLocation, Rotator(HitNormal));
	}
	return;
}
