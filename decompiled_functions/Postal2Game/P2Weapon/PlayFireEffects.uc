Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.PlayFireEffects'
simulated function PlayFireEffects()
{
	local Class MyMFClass;

	// End:0x2A3
	if(__NFUN_130__(__NFUN_119__(MyMFClass, none), __NFUN_132__(__NFUN_114__(MF, none), bMFAlwaysSpawn)))
	{
		// End:0x77
		if(bMFNoAttach)
		{
			SpawnPos = GetBoneCoords(MFBoneName).Origin;
			SpawnDir = GetBoneCoords(MFBoneName).XAxis;
			MF = __NFUN_278__(MyMFClass,,, SpawnPos, Rotator(SpawnDir));			
		}
		else
		{
			MF = __NFUN_278__(MyMFClass);
		}
		// End:0x1EA
		if(__NFUN_119__(xMuzzleFlashEmitter(MF), none))
		{
			// End:0xEF
			if(__NFUN_130__(Level.Game.bIsSingleplayer, P2GameInfoSingle(Level.Game).xManager.bDynamicLights))
			{
				xMuzzleFlashEmitter(MF).SetDynamicLight();
			}
			// End:0x1EA
			if(__NFUN_129__(bNoMFSetup))
			{
				xMuzzleFlashEmitter(MF).SetEmitterTexture(MFTex[SetNum]);
				xMuzzleFlashEmitter(MF).SetEmitterScale(MFScale[SetNum].Min, MFScale[SetNum].Max, MFScaleTime[SetNum]);
				xMuzzleFlashEmitter(MF).SetEmitterSize(MFSizeRange[SetNum].Min, MFSizeRange[SetNum].Max);
				xMuzzleFlashEmitter(MF).SetEmitterLifetime(MFLifetime[SetNum].Min, MFLifetime[SetNum].Max);
				xMuzzleFlashEmitter(MF).SetEmitterSpin(MFSpinRan[SetNum], MFSpinsPerSec[SetNum]);
			}
		}
		MF.__NFUN_272__(Owner);
		// End:0x216
		if(__NFUN_129__(bMFNoAttach))
		{
			AttachToBone(MF, MFBoneName);
		}
		MF.SetDirection(Vector(Rotation), 0.0000000);
		MF.SetRelativeRotation(MFRelativeRotation);
		MF.SetRelativeLocation(MFRelativeLocation);
		i = 0;
		J0x260:

		// End:0x2A3 [Loop If]
		if(__NFUN_150__(i, MF.Emitters.Length))
		{
			MF.Emitters[i].AutoDestroy = true;
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x260;
		}
	}
	return;
}
