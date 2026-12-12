Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.KrotchyController.LookForPeople.LookInNewDir'
function LookInNewDir()
{
	local float randang;

	randang = __NFUN_171__(__NFUN_171__(__NFUN_195__(), float(2)), 3.1415927);
	FocalPoint.X = __NFUN_188__(randang);
	FocalPoint.Y = __NFUN_187__(randang);
	FocalPoint.Z = 0.0000000;
	FocalPoint = __NFUN_215__(MyPawn.Location, __NFUN_213__(float(700), FocalPoint));
	return;
}
