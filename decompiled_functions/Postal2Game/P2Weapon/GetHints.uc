Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.GetHints'
function GetHints()
{
	local string str1;

	// End:0x4F
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_150__(int(ReloadCount), int(default.ReloadCount)), __NFUN_151__(AmmoType.AmmoAmount, 0)), bShowReloadHints), bAllowReloadHints))
	{
		str1 = ReloadHint1;
		return true;		
	}
	else
	{
		// End:0x86
		if(__NFUN_130__(bShowHints, bAllowHints))
		{
			str1 = HudHint1;
			str2 = HudHint2;
			str3 = HudHint3;
			return true;
		}
	}
	return false;
	return;
}
