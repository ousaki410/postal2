Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedMinigun.PlayFireEffects'
simulated function PlayFireEffects()
{
	local Class MyMFClass;

	// End:0x114
	if(__NFUN_119__(MyMFClass, none))
	{
		MF = __NFUN_278__(MyMFClass);
		// End:0x66
		if(__NFUN_119__(xMuzzleFlashEmitter(MF), none))
		{
			// End:0x66
			if(P2GameInfoSingle(Level.Game).xManager.bDynamicLights)
			{
				xMuzzleFlashEmitter(MF).SetDynamicLight();
			}
		}
		MF.__NFUN_272__(Owner);
		AttachToBone(MF, MuzzleFlashBone);
		MF.SetDirection(Vector(Rotation), 0.0000000);
		MF.SetRelativeRotation(MFRelativeRotation);
		MF.SetRelativeLocation(MFRelativeLocation);
		i = 0;
		J0xD1:

		// End:0x114 [Loop If]
		if(__NFUN_150__(i, MF.Emitters.Length))
		{
			MF.Emitters[i].AutoDestroy = true;
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xD1;
		}
	}
	return;
}
