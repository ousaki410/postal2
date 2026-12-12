Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.FriendsWithAnimal'
function FriendsWithAnimal()
{
	local @NULL aPawn;

	// End:0x78
	if(__NFUN_119__(aPawn, none))
	{
		acont = AnimalController(aPawn.Controller);
		// End:0x78
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(acont, none), __NFUN_119__(acont.Hero, none)), acont.Hero.bPlayer), MyPawn.bPlayerIsFriend))
		{
			return true;
		}
	}
	return false;
	return;
}
