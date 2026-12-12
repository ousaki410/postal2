Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ClipboardWeapon.PlayIdleAnim'
simulated function PlayIdleAnim()
{
	local @NULL p2p;

	// End:0x8C
	if(__NFUN_130__(__NFUN_119__(AmmoType, none), __NFUN_153__(AmmoType.AmmoAmount, AmmoType.MaxAmmo)))
	{
		checkg = P2GameInfoSingle(Level.Game);
		p2p = P2Player(Instigator.Controller);
		// End:0x83
		if(__NFUN_119__(checkg, none))
		{
			checkg.CheckForErrandCompletion(self, none, none, p2p, false);
		}
		SwapBackToHands();		
	}
	else
	{
		super.PlayIdleAnim();
	}
	return;
}
