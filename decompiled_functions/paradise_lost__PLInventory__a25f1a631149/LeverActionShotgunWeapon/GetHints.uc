Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.LeverActionShotgunWeapon.GetHints'
function GetHints()
{
	local string str1;

	// End:0x80
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bShowHints, bAllowHints), __NFUN_119__(P2GameInfoSingle(Level.Game), none)), P2GameInfoSingle(Level.Game).VerifySeqTime()), Pawn(Owner).Controller.bIsPlayer))
	{
		str1 = HudHint1;
		return true;
	}
	return false;
	return;
}
