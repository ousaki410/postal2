Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.PinataStyleExplodeEffects'
function PinataStyleExplodeEffects()
{
	local @NULL HitLocation;

	// End:0x1A
	if(__NFUN_119__(MyBody, none))
	{
		MyBody.DestroyHeadBoltons();
	}
	headeffects = __NFUN_278__(HeadExplosionEffect,,, HitLocation);
	headeffects.SetRelativeMotion(Momentum, Velocity);
	headeffects.__NFUN_264__(ExplodeHeadSound,,,, 100.0000000, GetRandPitch());
	// End:0x88
	if(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)))
	{
		bHidden = true;
	}
	__NFUN_113__('Exploding');
	return;
}
