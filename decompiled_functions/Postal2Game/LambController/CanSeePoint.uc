Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.CanSeePoint'
function CanSeePoint()
{
	local @NULL Looker;

	// End:0x26
	if(__NFUN_180__(usecone, float(0)))
	{
		usecone = FPSPawn(Looker).SeeViewCone;
	}
	// End:0x8C
	if(__NFUN_130__(__NFUN_130__(__NFUN_177__(__NFUN_219__(__NFUN_226__(__NFUN_216__(CheckLoc, Looker.Location)), Vector(Looker.Rotation)), usecone), __NFUN_119__(Looker.Controller, none)), __NFUN_548__(Looker.Location, CheckLoc)))
	{
		return true;
	}
	return false;
	return;
}
