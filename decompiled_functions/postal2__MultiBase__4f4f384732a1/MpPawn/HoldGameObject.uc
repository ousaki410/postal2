Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpPawn.HoldGameObject'
function HoldGameObject()
{
	local @NULL gameObj;

	// End:0x5A
	if(__NFUN_254__(GameObjBone, 'None'))
	{
		gameObj.__NFUN_3970__(5);
		gameObj.__NFUN_267__(Location);
		gameObj.__NFUN_298__(self);
		gameObj.SetRelativeLocation(vect(0.0000000, 0.0000000, 0.0000000));		
	}
	else
	{
		AttachToBone(gameObj, GameObjBone);
		gameObj.SetRelativeRotation(GameObjRot);
		gameObj.SetRelativeLocation(GameObjOffset);
	}
	return;
}
