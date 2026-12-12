Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.GrenadeLauncherWeapon.Notify_GetGrenade'
function Notify_GetGrenade()
{
	// End:0xBE
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game).xManager, none), P2GameInfoSingle(Level.Game).xManager.bSteamGrenadeLauncher))
	{
		// End:0x77
		if(__NFUN_114__(HandGrenade, none))
		{
			HandGrenade = __NFUN_278__(Class'EDStuff.GrenadeLauncherFPAttachment', self);
			AttachToBone(HandGrenade, 'mesh_shellprojectile');
		}
		// End:0xBE
		if(__NFUN_119__(HandGrenade, none))
		{
			HandGrenade.SetRelativeLocation(AttachLocation2);
			HandGrenade.SetDrawScale(AttachScale2);
			HandGrenade.AmbientGlow = AmbientGlow;
		}
	}
	return;
}
