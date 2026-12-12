Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.OtherCopsAround'
function OtherCopsAround()
{
	local bool ReturnValue;

	// End:0x8B
	foreach __NFUN_313__(Class'Postal2Game.P2MoCapPawn', P)
	{
		// End:0x8A
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P.Controller, none), P.Controller.__NFUN_514__(MyPawn)), __NFUN_129__(P.Controller.bStasis)), P.bAuthorityFigure), __NFUN_119__(P, MyPawn)))
		{			
			return true;
		}		
	}	
	return;
}
