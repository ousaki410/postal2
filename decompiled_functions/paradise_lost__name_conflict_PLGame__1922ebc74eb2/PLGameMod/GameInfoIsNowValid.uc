Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLGameMod.GameInfoIsNowValid'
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
