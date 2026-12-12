Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.SetupShell'
function SetupShell()
{
	// End:0xB9
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game).xManager, none), P2GameInfoSingle(Level.Game).xManager.bShellCases), Level.Game.bIsSingleplayer))
	{
		// End:0xB9
		if(__NFUN_130__(__NFUN_114__(SM, none), __NFUN_119__(ShellClass, none)))
		{
			SM = __NFUN_278__(Class'Postal2Game.P2ShellMaker', Instigator);
			AttachToBone(SM, ShellBoneName);
			SM.SetRelativeLocation(ShellRelativeLocation);
		}
	}
	// End:0xC8
	if(bCheckShell)
	{
		CheckShell();
	}
	return;
}
