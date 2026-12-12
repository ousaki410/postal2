Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ACTION_KillPlayer.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	P = P2GameInfo(C.Level.Game).GetPlayer();
	// End:0x89
	if(__NFUN_119__(P, none))
	{
		P2Pawn(P.Pawn).DestroyAllInventory();
		P.Pawn.Died(none, Class'Engine.DamageType', P.Pawn.Location);
	}
	return false;
	return;
}
