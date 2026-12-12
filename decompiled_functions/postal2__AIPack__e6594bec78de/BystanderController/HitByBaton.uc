Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.HitByBaton'
function HitByBaton()
{
	local @NULL Doer;

	// End:0x2D
	if(__NFUN_130__(__NFUN_129__(MyPawn.bMissingLimbs), __NFUN_178__(__NFUN_195__(), 0.7500000)))
	{
		GotoStateSave('RestAfterBatonHit');
	}
	return;
}
