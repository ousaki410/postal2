Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PeoplePart.GiveMomentum'
function GiveMomentum()
{
	local @NULL Momentum;

	__NFUN_3970__(6);
	Velocity = Momentum;
	__NFUN_184__(Velocity.Z, __NFUN_174__(__NFUN_171__(__NFUN_195__(), float(200)), float(200)));
	Acceleration.Z = -1000.0000000;
	bFixedRotationDir = true;
	RotationRate.Pitch = int(__NFUN_175__(__NFUN_171__(__NFUN_171__(float(2), SpinStartRate), __NFUN_195__()), SpinStartRate));
	RotationRate.Yaw = int(__NFUN_175__(__NFUN_171__(__NFUN_171__(float(2), SpinStartRate), __NFUN_195__()), SpinStartRate));
	RotationRate.Roll = int(__NFUN_175__(__NFUN_171__(__NFUN_171__(float(2), SpinStartRate), __NFUN_195__()), SpinStartRate));
	return;
}
