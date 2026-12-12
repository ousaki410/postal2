Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.CreateInventoryForDifficulty'
function CreateInventoryForDifficulty()
{
	local string WeaponClassName;

	GameSingle = P2GameInfoSingle(Level.Game);
	xManager = GameSingle.xManager;
	// End:0x11C
	if(__NFUN_130__(__NFUN_119__(GameSingle, none), GameSingle.InClassicMode()))
	{
		// End:0x11C
		if(__NFUN_155__(GameSingle.ClassicModeReplace.Length, 0))
		{
			i = 0;
			J0x68:

			// End:0x11C [Loop If]
			if(__NFUN_150__(i, GameSingle.ClassicModeReplace.Length))
			{
				OldClassName = GameSingle.ClassicModeReplace[i].OldClass;
				NewClassName = GameSingle.ClassicModeReplace[i].NewClass;
				// End:0xEB
				if(__NFUN_130__(__NFUN_119__(xManager, none), xManager.IsException(OldClassName)))
				{
					bException = true;
				}
				// End:0x112
				if(__NFUN_130__(__NFUN_122__(WeaponClassName, OldClassName), __NFUN_129__(bException)))
				{
					WeaponClassName = NewClassName;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x68;
			}
		}
	}
	return CreateInventory(WeaponClassName);
	return;
}
