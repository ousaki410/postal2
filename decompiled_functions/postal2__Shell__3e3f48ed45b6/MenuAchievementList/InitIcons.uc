Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAchievementList.InitIcons'
function InitIcons()
{
	local int i;

	ACH_MAX = P2AchievementManager(GetPlayerOwner().GetEntryLevel().GetAchievementManager()).NumAchievements();
	AchIcon.Length = ACH_MAX;
	ICON_GRID_Y = __NFUN_145__(ACH_MAX, 4);
	// End:0x64
	if(__NFUN_150__(__NFUN_144__(ICON_GRID_Y, 4), ACH_MAX))
	{
		__NFUN_165__(ICON_GRID_Y);
	}
	CurrentRes = GetPlayerOwner().ConsoleCommand("GETCURRENTRES");
	ScreenHeight = int(__NFUN_234__(CurrentRes, __NFUN_147__(__NFUN_147__(__NFUN_125__(CurrentRes), __NFUN_126__(CurrentRes, "x")), 1)));
	ScreenWidth = int(__NFUN_128__(CurrentRes, __NFUN_126__(CurrentRes, "x")));
	// End:0xE4
	if(__NFUN_152__(ScreenHeight, 480))
	{
		MenuHeight = 380.0000000;		
	}
	else
	{
		// End:0x101
		if(__NFUN_152__(ScreenHeight, 768))
		{
			MenuHeight = 550.0000000;			
		}
		else
		{
			// End:0x11E
			if(__NFUN_152__(ScreenHeight, 800))
			{
				MenuHeight = 700.0000000;				
			}
			else
			{
				MenuHeight = default.MenuHeight;
			}
		}
	}
	// End:0x146
	if(__NFUN_150__(ScreenWidth, 800))
	{
		MenuWidth = 600.0000000;		
	}
	else
	{
		MenuWidth = default.MenuWidth;
	}
	ImageLeftEdge = int(BorderLeft);
	ImageTopEdge = int(__NFUN_174__(__NFUN_174__(BorderTop, TitleHeight), TitleSpacingY));
	UsableWidth = int(__NFUN_175__(__NFUN_175__(MenuWidth, BorderLeft), BorderRight));
	UsableHeight = int(__NFUN_175__(__NFUN_175__(__NFUN_175__(__NFUN_175__(__NFUN_175__(MenuHeight, BorderTop), TitleHeight), TitleSpacingY), BorderBottom), __NFUN_171__(float(1), ItemHeight)));
	IconRowsDisplayed = __NFUN_145__(UsableHeight, 128);
	IconRowsLeftover = __NFUN_147__(UsableHeight, __NFUN_144__(IconRowsDisplayed, 128));
	// End:0x200
	if(__NFUN_151__(IconRowsLeftover, 0))
	{
		__NFUN_166__(IconRowsDisplayed);
	}
	IconContainer = CreateWindow(Class'UWindow.UWindowWindow', float(ImageLeftEdge), float(ImageTopEdge), float(UsableWidth), float(UsableHeight));
	ImageLeftEdge = 0;
	ImageTopEdge = 0;
	UsableHeight = int(__NFUN_171__(float(128), __NFUN_174__(float(ICON_GRID_Y), ItemSpacingY)));
	IconSpacingX = __NFUN_145__(__NFUN_147__(UsableWidth, __NFUN_144__(4, 128)), __NFUN_147__(4, 1));
	IconSpacingY = __NFUN_145__(__NFUN_147__(UsableHeight, __NFUN_144__(ICON_GRID_Y, 128)), __NFUN_147__(ICON_GRID_Y, 1));
	// End:0x2E1
	if(__NFUN_151__(IconSpacingX, IconSpacingY))
	{
		LeftOver = __NFUN_144__(4, __NFUN_147__(IconSpacingX, IconSpacingY));
		IconSpacingX = IconSpacingY;
		__NFUN_161__(ImageLeftEdge, __NFUN_145__(LeftOver, 2));
		__NFUN_162__(UsableWidth, __NFUN_145__(LeftOver, 2));
	}
	// End:0x334
	if(__NFUN_151__(IconSpacingY, IconSpacingX))
	{
		LeftOver = __NFUN_144__(ICON_GRID_Y, __NFUN_147__(IconSpacingY, IconSpacingX));
		IconSpacingY = IconSpacingX;
		__NFUN_161__(ImageTopEdge, __NFUN_145__(LeftOver, 2));
		__NFUN_162__(UsableHeight, __NFUN_145__(LeftOver, 2));
	}
	DefaultLeftEdge = ImageLeftEdge;
	i = 0;
	J0x346:

	// End:0x52A [Loop If]
	if(__NFUN_150__(i, ICON_GRID_Y))
	{
		j = 0;
		J0x35C:

		// End:0x505 [Loop If]
		if(__NFUN_150__(j, 4))
		{
			// End:0x4EB
			if(__NFUN_150__(k, ACH_MAX))
			{
				AchIcon[k] = ShellBitmapAchievementIcon(IconContainer.CreateWindow(Class'Shell.ShellBitmapAchievementIcon', float(ImageLeftEdge), float(ImageTopEdge), 128.0000000, 128.0000000));
				AchIcon[k].bStretch = true;
				AchIcon[k].bAlpha = false;
				AchIcon[k].bFit = true;
				AchIcon[k].bCenter = false;
				AchIcon[k].t = GenericLockedTex;
				AchIcon[k].R.X = 0;
				AchIcon[k].R.Y = 0;
				AchIcon[k].R.W = AchIcon[k].t.USize;
				AchIcon[k].R.H = AchIcon[k].t.VSize;
				AchIcon[k].MyMenu = self;
				__NFUN_165__(k);
			}
			__NFUN_161__(ImageLeftEdge, __NFUN_146__(128, IconSpacingX));
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x35C;
		}
		ImageLeftEdge = DefaultLeftEdge;
		__NFUN_161__(ImageTopEdge, __NFUN_146__(128, IconSpacingY));
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x346;
	}
	return;
}
