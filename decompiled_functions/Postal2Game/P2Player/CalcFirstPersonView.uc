Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.CalcFirstPersonView'
function CalcFirstPersonView()
{
	local @NULL CameraLocation;

	__NFUN_229__(Rotation, X1, Y1, z1);
	CameraRotation = Normalize(__NFUN_316__(Rotation, ShakeRot));
	CameraLocation = __NFUN_215__(__NFUN_215__(__NFUN_215__(__NFUN_215__(CameraLocation, Pawn.EyePosition()), __NFUN_213__(ShakeOffset.X, X1)), __NFUN_213__(ShakeOffset.Y, Y1)), __NFUN_213__(ShakeOffset.Z, z1));
	return;
}
