Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.RevolverWeapon.ExecutionFinished'
function ExecutionFinished()
{
	local @NULL MuzzleLoc;

	EmptyMarkedTargets();
	// End:0x4D
	if(__NFUN_130__(__NFUN_119__(MuzzleSmokeEmitterClass, none), __NFUN_255__(MuzzleBoneName, 'None')))
	{
		MuzzleLoc = GetBoneCoords(MuzzleBoneName).Origin;
		MuzzleSmokeEmitter = __NFUN_278__(MuzzleSmokeEmitterClass,,, MuzzleLoc);
	}
	// End:0x68
	if(__NFUN_119__(MuzzleSmokeEmitter, none))
	{
		AttachToBone(MuzzleSmokeEmitter, MuzzleBoneName);
	}
	// End:0x97
	if(__NFUN_130__(__NFUN_153__(ExecutionCount, MinExecutionCountForTaunt), __NFUN_154__(CatOnGun, 0)))
	{
		bPlayTaunt = true;
		TauntDelayTime = ExecutionAimTime;
	}
	// End:0xAE
	if(bHintMarkingTargets)
	{
		bHintMarkingTargets = false;
		UpdateHudHints();
	}
	// End:0xC8
	if(__NFUN_129__(AmmoType.HasAmmo()))
	{
		Finish();
	}
	return;
}
