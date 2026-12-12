Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ViewShake'
function ViewShake()
{
	local float DeltaTime;

	// End:0x107
	if(__NFUN_218__(ShakeOffsetRate, vect(0.0000000, 0.0000000, 0.0000000)))
	{
		__NFUN_184__(ShakeOffset.X, __NFUN_171__(DeltaTime, ShakeOffsetRate.X));
		CheckShake(ShakeOffsetMax.X, ShakeOffset.X, ShakeOffsetRate.X, ShakeOffsetTime.X, DeltaTime);
		__NFUN_184__(ShakeOffset.Y, __NFUN_171__(DeltaTime, ShakeOffsetRate.Y));
		CheckShake(ShakeOffsetMax.Y, ShakeOffset.Y, ShakeOffsetRate.Y, ShakeOffsetTime.Y, DeltaTime);
		__NFUN_184__(ShakeOffset.Z, __NFUN_171__(DeltaTime, ShakeOffsetRate.Z));
		CheckShake(ShakeOffsetMax.Z, ShakeOffset.Z, ShakeOffsetRate.Z, ShakeOffsetTime.Z, DeltaTime);
	}
	// End:0x1B7
	if(__NFUN_218__(ShakeRotRate, vect(0.0000000, 0.0000000, 0.0000000)))
	{
		UpdateShakeRotComponent(ShakeRotMax.X, ShakeRot.Pitch, ShakeRotRate.X, ShakeRotTime.X, DeltaTime);
		UpdateShakeRotComponent(ShakeRotMax.Y, ShakeRot.Yaw, ShakeRotRate.Y, ShakeRotTime.Y, DeltaTime);
		UpdateShakeRotComponent(ShakeRotMax.Z, ShakeRot.Roll, ShakeRotRate.Z, ShakeRotTime.Z, DeltaTime);
	}
	return;
}
