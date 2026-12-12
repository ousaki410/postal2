Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.PawnDied'
function PawnDied()
{
	local @NULL P;

	// End:0x75
	if(bIsOnUpperLevel)
	{
		MyPawn.SmerpToZStart = __NFUN_174__(Origin.Z, 0.0000000);
		MyPawn.SmerpToZFinish = __NFUN_174__(Origin.Z, 1180.0000000);
		MyPawn.bSmerpWhenKilled = true;
		MyPawn.SmerpTime = __NFUN_172__(SWITCH_LEVEL_TIME, 2.0000000);
	}
	super(Controller).PawnDied(P);
	return;
}
