Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.IsErrandWeapon'
function IsErrandWeapon()
{
	local @NULL W;

	G = P2GameInfoSingle(PlayerOwner.Level.Game);
	// End:0x2F
	if(__NFUN_114__(G, none))
	{
		return false;
	}
	D = G.GetCurrentDayBase();
	// End:0x51
	if(__NFUN_114__(D, none))
	{
		return false;
	}
	i = 0;
	J0x58:

	// End:0xB1 [Loop If]
	if(__NFUN_150__(i, D.PlayerInvList.Length))
	{
		// End:0xA7
		if(__NFUN_122__(__NFUN_235__(string(W.Class)), __NFUN_235__(string(D.PlayerInvList[i].InvClassName))))
		{
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x58;
	}
	return false;
	return;
}
