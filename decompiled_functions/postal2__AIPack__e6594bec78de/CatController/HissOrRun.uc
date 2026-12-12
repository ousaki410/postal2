Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CatController.HissOrRun'
function HissOrRun()
{
	local @NULL Other;

	// End:0x1F
	if(__NFUN_119__(Other, none))
	{
		DangerPos = Other.Location;
	}
	// End:0x51
	if(__NFUN_130__(__NFUN_178__(__NFUN_195__(), 0.2500000), __NFUN_119__(Other, none)))
	{
		Focus = Other;
		GotoStateSave('Hissing');		
	}
	else
	{
		MyPawn.PlayScaredSound();
		GotoStateSave('RunAway');
	}
	return;
}
