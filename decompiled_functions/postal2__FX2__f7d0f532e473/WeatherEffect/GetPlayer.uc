Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:334 Names Offset:64 Exports Count:152 Exports Offset:37720 Imports Count:156 Imports Offset:36360
GUID:39CABE214CE1128AD476C1A79E705F44
Generations Count:1
Performing command: 'obj decompile FX2.WeatherEffect.GetPlayer'
function GetPlayer()
{
	// End:0x14
	foreach __NFUN_313__(Class'Engine.PlayerController', Player)
	{
		// End:0x14
		break;		
	}	
	// End:0x2C
	if(__NFUN_114__(Player, none))
	{
		__NFUN_280__(1.0000000, false);		
	}
	else
	{
		__NFUN_272__(Player);
	}
	return;
}
