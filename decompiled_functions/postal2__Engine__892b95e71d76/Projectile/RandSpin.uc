Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Projectile.RandSpin'
final simulated function RandSpin()
{
	local float spinRate;

	DesiredRotation = __NFUN_320__();
	RotationRate.Yaw = int(__NFUN_175__(__NFUN_171__(__NFUN_171__(spinRate, float(2)), __NFUN_195__()), spinRate));
	RotationRate.Pitch = int(__NFUN_175__(__NFUN_171__(__NFUN_171__(spinRate, float(2)), __NFUN_195__()), spinRate));
	RotationRate.Roll = int(__NFUN_175__(__NFUN_171__(__NFUN_171__(spinRate, float(2)), __NFUN_195__()), spinRate));
	return;
}
