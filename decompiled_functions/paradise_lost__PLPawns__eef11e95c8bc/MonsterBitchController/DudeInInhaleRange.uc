Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.DudeInInhaleRange'
function DudeInInhaleRange()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Dude, none))
	{
		return false;
	}
	VDiff = __NFUN_216__(Pawn.Location, Dude.Location);
	VDiff.Z = 0.0000000;
	// End:0x74
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(DudeOutOfRange()), __NFUN_176__(__NFUN_225__(VDiff), INHALE_RANGE_MAX)), __NFUN_177__(__NFUN_225__(VDiff), INHALE_RANGE_MIN)))
	{
		return true;
	}
	return false;
	return;
}
