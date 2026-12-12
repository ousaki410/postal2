Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.CheckToTakeCrapBase'
function CheckToTakeCrapBase()
{
	local float usedot;

	usedot = __NFUN_219__(Vector(Hero.Rotation), __NFUN_226__(__NFUN_216__(Hero.Location, MyPawn.Location)));
	// End:0x5D
	if(__NFUN_130__(__NFUN_151__(CrapCount, 0), __NFUN_177__(usedot, float(0))))
	{
		GotoStateSave('TakeCrap');
	}
	return;
}
