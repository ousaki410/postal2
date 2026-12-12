Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.KrotchyController.CheckForCustomerStandTouch'
function CheckForCustomerStandTouch()
{
	local @NULL CheckMe;

	// End:0x6D
	if(__NFUN_130__(__NFUN_119__(CheckMe, none), __NFUN_119__(CustomerStand, none)))
	{
		Dist = __NFUN_225__(__NFUN_216__(CustomerStand.Location, CheckMe.Location));
		return __NFUN_178__(Dist, __NFUN_174__(CustomerStand.CollisionRadius, __NFUN_171__(float(2), CheckMe.CollisionRadius)));		
	}
	else
	{
		return false;
	}
	return;
}
