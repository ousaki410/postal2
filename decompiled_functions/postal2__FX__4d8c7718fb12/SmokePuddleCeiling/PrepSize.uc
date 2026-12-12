Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.SmokePuddleCeiling.PrepSize'
function PrepSize()
{
	local float UseRadius;

	Count = __NFUN_171__(UseRadius, 0.2300000);
	__NFUN_184__(Count, float(10));
	Count = float(P2GameInfo(Level.Game).ModifyBySmokeDetail(int(Count)));
	ClientPrepSize(UseRadius, Count);
	return;
}
