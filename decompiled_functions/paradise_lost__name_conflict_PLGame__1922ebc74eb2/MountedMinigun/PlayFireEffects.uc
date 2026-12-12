Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedMinigun.PlayFireEffects'
simulated function PlayFireEffects()
{
	local int i;

	// End:0xD4
	if(__NFUN_130__(__NFUN_119__(MFClass, none), __NFUN_114__(MF, none)))
	{
		MF = __NFUN_278__(MFClass);
		MF.__NFUN_272__(Owner);
		AttachToBone(MF, MuzzleFlashBone);
		MF.SetDirection(Vector(Rotation), 0.0000000);
		MF.SetRelativeRotation(MFRelativeRotation);
		MF.SetRelativeLocation(MFRelativeLocation);
		i = 0;
		J0x91:

		// End:0xD4 [Loop If]
		if(__NFUN_150__(i, MF.Emitters.Length))
		{
			MF.Emitters[i].AutoDestroy = true;
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x91;
		}
	}
	return;
}
