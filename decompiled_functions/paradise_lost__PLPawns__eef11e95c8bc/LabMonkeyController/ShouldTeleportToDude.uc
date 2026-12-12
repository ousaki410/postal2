Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyController.ShouldTeleportToDude'
function ShouldTeleportToDude()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(PostalDude, none))
	{
		return false;
	}
	return __NFUN_130__(__NFUN_153__(PathNotFoundCount, PathNotFoundMax), __NFUN_129__(IsPawnFacingActor(PostalDude, Pawn, OutOfSightAngle)));
	return;
}
