Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.DestroyBolton'
function DestroyBolton()
{
	local int DestroyThis;

	// End:0x3F
	if(__NFUN_119__(Boltons[DestroyThis].part, none))
	{
		Boltons[DestroyThis].part.__NFUN_279__();
		Boltons[DestroyThis].part = none;
	}
	return;
}
