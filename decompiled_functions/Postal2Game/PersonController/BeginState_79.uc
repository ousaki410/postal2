Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.PatOutFire.BeginState'
function BeginState()
{
	PrintThisState();
	Focus = none;
	FocalPoint = __NFUN_215__(MyPawn.Location, __NFUN_213__(float(1024), Vector(MyPawn.Rotation)));
	// End:0x88
	if(__NFUN_130__(__NFUN_119__(MyPawn.MyBodyFire, none), __NFUN_129__(MyPawn.MyBodyFire.bDeleteMe)))
	{
		MyPawn.MyBodyFire.__NFUN_113__('Fading');
	}
	return;
}
