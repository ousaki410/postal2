Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.FindAir.PickDestination'
function PickDestination()
{
	local bool bNoCharge;

	Destination = __NFUN_252__();
	Destination.Z = 1.0000000;
	Destination = __NFUN_215__(Pawn.Location, __NFUN_213__(float(200), Destination));
	return;
}
