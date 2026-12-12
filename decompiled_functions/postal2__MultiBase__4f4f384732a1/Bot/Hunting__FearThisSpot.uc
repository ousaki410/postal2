Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.Hunting.FearThisSpot'
function FearThisSpot()
{
	local @NULL ASpot;

	Destination = __NFUN_215__(Pawn.Location, __NFUN_213__(float(200), __NFUN_226__(__NFUN_215__(__NFUN_226__(__NFUN_216__(Destination, Pawn.Location)), __NFUN_226__(__NFUN_216__(Pawn.Location, ASpot.Location))))));
	MoveTarget = none;
	__NFUN_113__('Hunting', 'SpecialNavig');
	return;
}
