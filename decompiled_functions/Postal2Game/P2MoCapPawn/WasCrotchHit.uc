Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.WasCrotchHit'
function WasCrotchHit()
{
	local @NULL HitLocation;

	CrotchLoc = Location;
	__NFUN_185__(CrotchLoc.Z, float(0));
	hitvec = __NFUN_216__(HitLocation, CrotchLoc);
	Dir = __NFUN_226__(hitvec);
	// End:0x68
	if(__NFUN_177__(__NFUN_219__(Dir, Vector(Rotation)), 0.8000000))
	{
		// End:0x68
		if(__NFUN_176__(__NFUN_186__(hitvec.Z), float(10)))
		{
			return true;
		}
	}
	return false;
	return;
}
