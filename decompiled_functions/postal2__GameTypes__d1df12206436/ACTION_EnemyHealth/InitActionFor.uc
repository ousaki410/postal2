Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.ACTION_EnemyHealth.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x4E
	if(__NFUN_119__(AWPlayer(GetPlayer(C)), none))
	{
		AWPlayer(GetPlayer(C)).StartKillBoss(HudPawnIcon, EnemyTag, bPercentageDisplay, bHealthBar, HealthBarText);		
	}
	else
	{
		__NFUN_232__(" Tried to start action without AWPlayer");
	}
	return false;
	return;
}
