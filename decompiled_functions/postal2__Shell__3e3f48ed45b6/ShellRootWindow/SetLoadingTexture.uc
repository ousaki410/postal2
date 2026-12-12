Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.SetLoadingTexture'
function SetLoadingTexture()
{
	local string MapName;

	MapName = ParseLevelName(MapName);
	i = __NFUN_126__(__NFUN_235__(MapName), ".FUK");
	// End:0x47
	if(__NFUN_155__(i, -1))
	{
		MapName = __NFUN_128__(MapName, i);
	}
	LevSumObject = DynamicLoadObject(__NFUN_112__(MapName, ".LevelSummary"), Class'Engine.LevelSummary', true);
	// End:0x123
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(LevSumObject, none), __NFUN_119__(LevelSummary(LevSumObject), none)), __NFUN_123__(__NFUN_235__(MapName), __NFUN_235__(GetStartupMap()))), __NFUN_123__(__NFUN_235__(MapName), __NFUN_235__("entry"))), __NFUN_123__(__NFUN_235__(MapName), __NFUN_235__("index"))))
	{
		LevSum = LevelSummary(LevSumObject);
		// End:0x115
		if(__NFUN_119__(Texture(LevSum.Screenshot), none))
		{
			LoadingTexture = Texture(LevSum.Screenshot);			
		}
		else
		{
			LoadingTexture = default.LoadingTexture;
		}		
	}
	else
	{
		// End:0x18F
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_114__(LevSumObject, none), __NFUN_114__(LevelSummary(LevSumObject), none)), __NFUN_123__(__NFUN_235__(MapName), __NFUN_235__(GetStartupMap()))), __NFUN_123__(__NFUN_235__(MapName), __NFUN_235__("entry"))), __NFUN_123__(__NFUN_235__(MapName), __NFUN_235__("index"))))
		{
			LoadingTexture = default.LoadingTexture;
		}
	}
	return;
}
