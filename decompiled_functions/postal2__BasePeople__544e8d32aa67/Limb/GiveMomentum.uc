Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Limb.GiveMomentum'
function GiveMomentum()
{
	local @NULL Momentum;

	__NFUN_3970__(6);
	Velocity = __NFUN_214__(Momentum, Mass);
	Acceleration.Z = -1000.0000000;
	MakeBloodFlow();
	bRotateToDesired = false;
	bFixedRotationDir = true;
	RotationRate.Pitch = int(__NFUN_175__(__NFUN_171__(__NFUN_171__(float(2), SpinStartRate), __NFUN_195__()), SpinStartRate));
	RotationRate.Yaw = int(__NFUN_175__(__NFUN_171__(__NFUN_171__(float(2), SpinStartRate), __NFUN_195__()), SpinStartRate));
	RotationRate.Roll = int(__NFUN_175__(__NFUN_171__(__NFUN_171__(float(2), SpinStartRate), __NFUN_195__()), SpinStartRate));
	bBounce = true;
	return;
}
