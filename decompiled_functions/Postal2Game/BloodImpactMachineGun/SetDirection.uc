Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.BloodImpactMachineGun.SetDirection'
function SetDirection()
{
	local @NULL Dir;

	Dir.Z = __NFUN_172__(Dir.Z, float(2));
	usevect = __NFUN_213__(float(20), Dir);
	Emitters[0].StartVelocityRange.X.Max = __NFUN_174__(usevect.X, float(15));
	Emitters[0].StartVelocityRange.X.Min = __NFUN_175__(usevect.X, float(15));
	Emitters[0].StartVelocityRange.Y.Max = __NFUN_174__(usevect.Y, float(15));
	Emitters[0].StartVelocityRange.Y.Min = __NFUN_175__(usevect.Y, float(15));
	Emitters[0].StartVelocityRange.Z.Max = __NFUN_174__(usevect.Z, float(15));
	Emitters[0].StartVelocityRange.Z.Min = __NFUN_175__(usevect.Z, float(15));
	usevect = __NFUN_213__(float(220), Dir);
	Emitters[1].StartVelocityRange.X.Max = __NFUN_174__(usevect.X, float(40));
	Emitters[1].StartVelocityRange.X.Min = __NFUN_175__(usevect.X, float(40));
	Emitters[1].StartVelocityRange.Y.Max = __NFUN_174__(usevect.Y, float(40));
	Emitters[1].StartVelocityRange.Y.Min = __NFUN_175__(usevect.Y, float(40));
	Emitters[1].StartVelocityRange.Z.Max = __NFUN_174__(usevect.Z, float(40));
	Emitters[1].StartVelocityRange.Z.Min = __NFUN_175__(usevect.Z, float(40));
	return;
}
