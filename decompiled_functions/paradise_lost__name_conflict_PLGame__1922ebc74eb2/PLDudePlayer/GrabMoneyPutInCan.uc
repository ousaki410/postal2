Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLDudePlayer.GrabMoneyPutInCan'
function GrabMoneyPutInCan()
{
	local int MoneyToGet;

	canweap = ClipboardWeapon(Pawn.Weapon);
	// End:0x3B
	if(__NFUN_119__(PhotoWeapon(canweap), none))
	{
		canweap.CauseAltFire();		
	}
	else
	{
		// End:0x69
		if(__NFUN_119__(canweap, none))
		{
			canweap.CauseAltFire();
			canweap.PendingMoney = MoneyToGet;
		}
	}
	return;
}
