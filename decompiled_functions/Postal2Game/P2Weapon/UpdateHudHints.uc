Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.UpdateHudHints'
function UpdateHudHints()
{
	local @NULL p2p;

	// End:0x95
	if(__NFUN_119__(Instigator, none))
	{
		p2p = P2Player(Instigator.Controller);
		// End:0x95
		if(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_119__(P2HUD(p2p.myHUD), none)))
		{
			GetHints(str1, str2, str3, InfiniteHintTime);
			P2HUD(p2p.myHUD).SetWeapHints(str1, str2, str3, InfiniteHintTime);
		}
	}
	return;
}
