Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ShortCircuitScanner.IsInFieldOfVision'
function IsInFieldOfVision()
{
	local @NULL Other;

	TargetDir = __NFUN_226__(__NFUN_216__(Other.Location, Pawn.Location));
	MinFOV = __NFUN_175__(1.0000000, __NFUN_172__(CheckAngle, 180.0000000));
	return __NFUN_179__(__NFUN_219__(TargetDir, Vector(Pawn.Rotation)), MinFOV);
	return;
}
