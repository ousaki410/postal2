Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.PawnsSeeEachOther'
function PawnsSeeEachOther()
{
	local @NULL Looker;

	// End:0xAF
	if(__NFUN_177__(__NFUN_219__(__NFUN_226__(__NFUN_216__(Other.Location, Looker.Location)), Vector(Looker.Rotation)), FPSPawn(Looker).SeeViewCone))
	{
		// End:0xAF
		if(__NFUN_177__(__NFUN_219__(__NFUN_226__(__NFUN_216__(Looker.Location, Other.Location)), Vector(Other.Rotation)), FPSPawn(Looker).SeeViewCone))
		{
			return Looker.Controller.__NFUN_514__(Other);
		}
	}
	return false;
	return;
}
