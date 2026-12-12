Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.AddPersistentWindow'
function AddPersistentWindow()
{
	local @NULL DestroyedWindow;

	LevelName = P2GameInfo(Level.Game).ParseLevelName(Level.GetLocalURL());
	// End:0x5E
	if(__NFUN_124__(__NFUN_234__(LevelName, 4), ".fuk"))
	{
		LevelName = __NFUN_128__(LevelName, __NFUN_147__(__NFUN_125__(LevelName), 4));
	}
	i = 0;
	J0x65:

	// End:0xC6 [Loop If]
	if(__NFUN_150__(i, WindowsArr.Length))
	{
		// End:0xBC
		if(__NFUN_130__(__NFUN_254__(WindowsArr[i].WindowName, DestroyedWindow.Name), __NFUN_124__(WindowsArr[i].LevelName, LevelName)))
		{
			bDontAdd = true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x65;
	}
	// End:0x11E
	if(__NFUN_129__(bDontAdd))
	{
		i = WindowsArr.Length;
		WindowsArr.Insert(i, 1);
		WindowsArr[i].LevelName = LevelName;
		WindowsArr[i].WindowName = DestroyedWindow.Name;
	}
	return;
}
