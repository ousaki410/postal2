Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:334 Names Offset:64 Exports Count:152 Exports Offset:37720 Imports Count:156 Imports Offset:36360
GUID:39CABE214CE1128AD476C1A79E705F44
Generations Count:1
Performing command: 'obj decompile FX2.EmitterMuzzleFlash.DrawEmitter'
simulated function DrawEmitter()
{
	local @NULL StartTrace;

	StartTrace = GetBoneCoords('flash01').Origin;
	FireDirection = GetBoneCoords('flash01').XAxis;
	// End:0x79
	if(__NFUN_119__(ThirdPersonMuzzleFlashClass, none))
	{
		TempEffect = __NFUN_278__(ThirdPersonMuzzleFlashClass,,, StartTrace, Rotator(FireDirection));
		Emitter(TempEffect).AutoDestroy = true;
		AttachToBone(TempEffect, 'flash01');
	}
	return;
}
