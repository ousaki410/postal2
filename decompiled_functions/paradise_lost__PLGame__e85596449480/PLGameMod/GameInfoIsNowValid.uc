Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.PLGameMod.GameInfoIsNowValid'
function GameInfoIsNowValid()
{
	local @NULL Z;

	// End:0x20
	foreach __NFUN_313__(Class'PLPawns.PLZombieController', Z)
	{
		Z.GameInfoIsNowValid();		
	}	
	// End:0x41
	foreach __NFUN_313__(Class'PLPawns.Colemen', C)
	{
		C.GameInfoIsNowValid();		
	}	
	// End:0x62
	foreach __NFUN_313__(Class'PLPawns.PLFanatics', f)
	{
		f.GameInfoIsNowValid();		
	}	
	// End:0x83
	foreach __NFUN_313__(Class'PLPawns.PLKumquat', k)
	{
		k.GameInfoIsNowValid();		
	}	
	// End:0xA4
	foreach __NFUN_313__(Class'PLPawns.PLPostalBabe', B)
	{
		B.GameInfoIsNowValid();		
	}	
	// End:0xC5
	foreach __NFUN_313__(Class'PLPawns.PLRWSFollower', R)
	{
		R.GameInfoIsNowValid();		
	}	
	// End:0xE6
	foreach __NFUN_313__(Class'PLPawns.PLRWSStaff', S)
	{
		S.GameInfoIsNowValid();		
	}	
	super.GameInfoIsNowValid();
	return;
}
