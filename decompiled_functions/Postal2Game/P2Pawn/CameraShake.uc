Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.CameraShake'
function CameraShake()
{
	local @NULL ReturnValue;

	PC = PlayerController(Controller);
	// End:0x21
	if(__NFUN_114__(PC, none))
	{
		return shakevect;
	}
	__NFUN_229__(PC.Rotation, X, Y, Z);
	shakevect = __NFUN_215__(__NFUN_215__(__NFUN_213__(PC.ShakeOffset.X, X), __NFUN_213__(PC.ShakeOffset.Y, Y)), __NFUN_213__(PC.ShakeOffset.Z, Z));
	return shakevect;
	return;
}
