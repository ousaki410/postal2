Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.ShouldLeapTowardsDude'
function ShouldLeapTowardsDude()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		return false;
	}
	// End:0x2A
	if(__NFUN_243__(IsInArenaVolume(PostalDude), IsInArenaVolume(Pawn)))
	{
		return true;
	}
	// End:0x56
	if(__NFUN_179__(__NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location)), LeapTowardMinDistance))
	{
		return true;
	}
	return false;
	return;
}
