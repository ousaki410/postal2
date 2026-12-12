Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.CheckShell'
function CheckShell()
{
	local int i;

	// End:0xB4
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game).xManager, none), P2GameInfoSingle(Level.Game).xManager.bShellCases), Level.Game.bIsSingleplayer))
	{
		i = 0;
		J0x71:

		// End:0xB1 [Loop If]
		if(__NFUN_150__(i, Skins.Length))
		{
			// End:0xA7
			if(__NFUN_114__(Skins[i], ShellTex))
			{
				Skins[i] = InvShellTex;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x71;
		}		
	}
	else
	{
		i = 0;
		J0xBB:

		// End:0x118 [Loop If]
		if(__NFUN_150__(i, Skins.Length))
		{
			// End:0x10E
			if(__NFUN_130__(__NFUN_114__(default.Skins[i], ShellTex), __NFUN_114__(Skins[i], InvShellTex)))
			{
				Skins[i] = default.Skins[i];
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xBB;
		}
	}
	return;
}
