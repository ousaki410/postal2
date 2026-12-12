Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.SetWeapHints'
function SetWeapHints()
{
	local string str1;

	WeapHint1 = str1;
	WeapHint2 = str2;
	WeapHint3 = str3;
	// End:0x4C
	if(__NFUN_154__(int(InfiniteTime), 0))
	{
		WeapHintDeathTime = __NFUN_174__(Level.TimeSeconds, 6.0000000);		
	}
	else
	{
		WeapHintDeathTime = -1.0000000;
	}
	return;
}
