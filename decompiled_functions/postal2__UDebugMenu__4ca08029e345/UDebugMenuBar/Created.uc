Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugMenuBar.Created'
function Created()
{
	super.Created();
	GameItem = AddItem("&Game");
	Game = GameItem.CreateMenu(Class'UWindow.UWindowPulldownMenu');
	Game.MyMenuBar = self;
	Game.AddMenuItem("ScreenShot", none);
	Game.AddMenuItem("Flush", none);
	Game.AddMenuItem("-", none);
	Game.AddMenuItem("E&xit", none);
	RModesItem = AddItem("&Render Modes");
	RModes = RModesItem.CreateMenu(Class'UWindow.UWindowPulldownMenu');
	RModes.MyMenuBar = self;
	RModes.AddMenuItem("&Wireframe", none);
	RModes.AddMenuItem("&Zones", none);
	RModes.AddMenuItem("&Flat Shaded BSP", none);
	RModes.AddMenuItem("&BSP Splits", none);
	RModes.AddMenuItem("&Regular", none);
	RModes.AddMenuItem("&Unlit", none);
	RModes.AddMenuItem("&Lighting Only", none);
	RModes.AddMenuItem("&Depth Complexity", none);
	RModes.AddMenuItem("-", none);
	RModes.AddMenuItem("&Top Down", none);
	RModes.AddMenuItem("&Front", none);
	RModes.AddMenuItem("&Side", none);
	RendItem = AddItem("Render &Commands");
	Rend = RendItem.CreateMenu(Class'UWindow.UWindowPulldownMenu');
	Rend.MyMenuBar = self;
	Rend.AddMenuItem("&Blend", none);
	Rend.AddMenuItem("&Bone", none);
	Rend.AddMenuItem("&Skin", none);
	StatsItem = AddItem("&Stats");
	Stats = StatsItem.CreateMenu(Class'UWindow.UWindowPulldownMenu');
	Stats.MyMenuBar = self;
	Stats.AddMenuItem("&All", none);
	Stats.AddMenuItem("&None", none);
	Stats.AddMenuItem("-", none);
	Stats.AddMenuItem("&Render", none);
	Stats.AddMenuItem("&Game", none);
	Stats.AddMenuItem("&Hardware", none);
	Stats.AddMenuItem("Ne&t", none);
	Stats.AddMenuItem("Ani&m", none);
	ShowItem = AddItem("Sho&w Commands");
	Show = ShowItem.CreateMenu(Class'UWindow.UWindowPulldownMenu');
	Show.MyMenuBar = self;
	Show.AddMenuItem("Show &Actors", none);
	Show.AddMenuItem("Show Static &Meshes", none);
	Show.AddMenuItem("Show &Terrain", none);
	Show.AddMenuItem("Show &Fog", none);
	Show.AddMenuItem("Show &Sky", none);
	Show.AddMenuItem("Show &Coronas", none);
	Show.AddMenuItem("Show &Particles", none);
	KDrawItem = AddItem("&Karma Physics");
	KDraw = KDrawItem.CreateMenu(Class'UWindow.UWindowPulldownMenu');
	KDraw.MyMenuBar = self;
	KDraw.AddMenuItem("&Collision", none);
	KDraw.AddMenuItem("C&ontacts", none);
	KDraw.AddMenuItem("&Triangles", none);
	KDraw.AddMenuItem("Co&m", none);
	KDraw.AddMenuItem("-", none);
	KDraw.AddMenuItem("KStop", none);
	KDraw.AddMenuItem("KStep", none);
	bShowMenu = true;
	Spacing = 12;
	return;
}
