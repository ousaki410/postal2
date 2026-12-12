Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CatController.RunAwayFromToucher.TryThisDirection'
function TryThisDirection()
{
	local @NULL checkpoint;

	Dir = __NFUN_216__(MyPawn.Location, DangerPos);
	__NFUN_213__(float(512), __NFUN_226__(Dir));
	checkpoint = __NFUN_215__(__NFUN_213__(float(512), __NFUN_226__(Dir)), MyPawn.Location);
	GetMovePointOrHugWalls(checkpoint, MyPawn.Location, 512.0000000, true);
	SetEndPoint(checkpoint, 70.0000000);
	return;
}
