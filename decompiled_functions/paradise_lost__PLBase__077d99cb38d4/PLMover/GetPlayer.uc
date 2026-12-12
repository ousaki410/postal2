Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:277 Names Offset:64 Exports Count:172 Exports Offset:41478 Imports Count:150 Imports Offset:40172
GUID:4AC039C54FC3EDD965502C841FCC49AD
Generations Count:1
Performing command: 'obj decompile PLBase.PLMover.GetPlayer'
function GetPlayer()
{
	local @NULL ReturnValue;

	// End:0x49
	foreach __NFUN_313__(Class'Engine.Pawn', Player)
	{
		// End:0x48
		if(__NFUN_130__(__NFUN_119__(Player.Controller, none), Player.Controller.bIsPlayer))
		{			
			return Player;
		}		
	}	
	return none;
	return;
}
