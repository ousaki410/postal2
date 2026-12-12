Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.DudeInLongPunchRange'
function DudeInLongPunchRange()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Dude, none))
	{
		return false;
	}
	TraceStart = Pawn.Location;
	__NFUN_184__(TraceStart.Z, __NFUN_172__(3248.0000000, 2.0000000));
	TraceEnd = Dude.Location;
	__NFUN_184__(TraceEnd.Z, __NFUN_172__(Dude.CollisionHeight, 2.4000001));
	VDiff = __NFUN_216__(Pawn.Location, Dude.Location);
	__NFUN_223__(TraceStart, __NFUN_212__(__NFUN_226__(VDiff), 300.0000000));
	// End:0xBB
	if(__NFUN_129__(__NFUN_548__(TraceEnd, TraceStart)))
	{
		return false;
	}
	VDiff.Z = 0.0000000;
	// End:0xEB
	if(__NFUN_130__(__NFUN_129__(DudeOutOfRange()), __NFUN_177__(__NFUN_225__(VDiff), LONG_PUNCH_RANGE)))
	{
		return true;
	}
	return false;
	return;
}
