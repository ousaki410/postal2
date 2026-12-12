Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.GrenadeLauncherWeapon.Notify_InsertGrenade'
function Notify_InsertGrenade()
{
	// End:0x80
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game).xManager, none), P2GameInfoSingle(Level.Game).xManager.bSteamGrenadeLauncher))
	{
		// End:0x80
		if(__NFUN_119__(HandGrenade, none))
		{
			HandGrenade.SetDrawScale(AttachScale);
			HandGrenade.SetRelativeLocation(AttachLocation);
		}
	}
	return;
}
