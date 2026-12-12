Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuImageBusted.Created'
function Created()
{
	local string CurrentRes;

	TextureImageName = GetGameSingle().ArrestedScreenTex;
	CurrentRes = GetPlayerOwner().ConsoleCommand("GETCURRENTRES");
	ScreenHeight = int(__NFUN_234__(CurrentRes, __NFUN_147__(__NFUN_147__(__NFUN_125__(CurrentRes), __NFUN_126__(CurrentRes, "x")), 1)));
	ScreenWidth = int(__NFUN_128__(CurrentRes, __NFUN_126__(CurrentRes, "x")));
	MenuWidth = float(ScreenWidth);
	MenuHeight = float(ScreenHeight);
	super.Created();
	return;
}
