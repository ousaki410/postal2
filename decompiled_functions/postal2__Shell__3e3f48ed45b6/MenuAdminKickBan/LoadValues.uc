Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAdminKickBan.LoadValues'
function LoadValues()
{
	local array<@NULL> PRIArray;

	PlayerCombo.Clear();
	PlayerCombo.SetButtons(true);
	__NFUN_184__(PlayerCombo.EditBoxWidth, float(100));
	PRIArray = GetPlayerOwner().GameReplicationInfo.PRIArray;
	i = 0;
	J0x58:

	// End:0xC6 [Loop If]
	if(__NFUN_150__(i, PRIArray.Length))
	{
		PRI = MpPlayerReplicationInfo(PRIArray[i]);
		// End:0xBC
		if(__NFUN_130__(__NFUN_119__(PRI, none), __NFUN_129__(PRI.bBot)))
		{
			PlayerCombo.AddItem(PRI.PlayerName);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x58;
	}
	PlayerCombo.SetSelectedIndex(0);
	return;
}
