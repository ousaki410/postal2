Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.LookInRandomDirection'
function LookInRandomDirection()
{
	local @NULL checkpos;

	userot = Pawn.Rotation;
	__NFUN_161__(userot.Yaw, int(__NFUN_175__(__NFUN_171__(__NFUN_195__(), float(32768)), float(16384))));
	userot.Yaw = __NFUN_156__(userot.Yaw, 65535);
	checkpos = __NFUN_215__(__NFUN_213__(float(4096), Vector(userot)), Pawn.Location);
	Focus = none;
	FocalPoint = checkpos;
	return;
}
