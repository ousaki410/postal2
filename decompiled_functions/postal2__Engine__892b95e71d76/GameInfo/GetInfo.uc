Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.GetInfo'
function GetInfo()
{
	local string ReturnValue;

	// End:0x24
	if(__NFUN_119__(GameStats, none))
	{
		ResultSet = "\\worldlog\\true";		
	}
	else
	{
		ResultSet = "\\worldlog\\false";
	}
	// End:0x6A
	if(__NFUN_119__(GameStats, none))
	{
		ResultSet = __NFUN_112__(ResultSet, "\\wantworldlog\\true");		
	}
	else
	{
		ResultSet = __NFUN_112__(ResultSet, "\\wantworldlog\\false");
	}
	// End:0xEF
	if(__NFUN_130__(__NFUN_119__(Level.Game.AccessControl, none), Level.Game.AccessControl.RequiresPassword()))
	{
		ResultSet = __NFUN_112__(ResultSet, "\\password\\true");		
	}
	else
	{
		ResultSet = __NFUN_112__(ResultSet, "\\password\\false");
	}
	return ResultSet;
	return;
}
