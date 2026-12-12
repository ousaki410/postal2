Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DoorBoard.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	Velocity = __NFUN_213__(0.5000000, __NFUN_215__(__NFUN_212__(__NFUN_213__(__NFUN_219__(Velocity, HitNormal), HitNormal), -2.0000000), Velocity));
	speed = __NFUN_225__(Velocity);
	__NFUN_231__("hit wall in board");
	RotationRate.Yaw = int(__NFUN_171__(float(RotationRate.Yaw), 0.7500000));
	RotationRate.Roll = int(__NFUN_171__(float(RotationRate.Roll), 0.7500000));
	RotationRate.Pitch = int(__NFUN_171__(float(RotationRate.Pitch), 0.7500000));
	return;
}
