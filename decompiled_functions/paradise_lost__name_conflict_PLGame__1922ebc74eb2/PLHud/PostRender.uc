Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLHud.PostRender'
simulated event PostRender()
{
	local @NULL Canvas;

	// End:0x19
	if(PLDudePlayer(Owner).bUsingMountedWeapon)
	{
		return;
	}
	// End:0xB8
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(OurPlayer.CurrentScreen, none), OurPlayer.CurrentScreen.ShouldDrawHUD()), __NFUN_129__(AreAnyRootWindowsRunning())))
	{
		// End:0xB8
		if(__NFUN_129__(PlayerOwner.bBehindView))
		{
			// End:0xB8
			if(__NFUN_130__(__NFUN_119__(PLPostalDude(PawnOwner), none), __NFUN_119__(PLPostalDude(PawnOwner).LeftHandBird, none)))
			{
				PLPostalDude(PawnOwner).LeftHandBird.RenderOverlays(Canvas);
			}
		}
	}
	// End:0xD5
	if(__NFUN_155__(int(StartActive), 0))
	{
		DrawSwirl(Canvas, startinjuries);
	}
	// End:0xF2
	if(__NFUN_155__(int(WalkActive), 0))
	{
		DrawSwirl(Canvas, walkinjuries);
	}
	// End:0x10F
	if(__NFUN_155__(int(StopActive), 0))
	{
		DrawSwirl(Canvas, stopinjuries);
	}
	SM = OurPlayer.GetCurrentSceneManager();
	// End:0x17C
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(SM, none), __NFUN_129__(SM.bLetPlayerSkip)), SM.bLetPlayerFastForward), __NFUN_154__(int(OurPlayer.bWantsToSkip), 1)))
	{
		DrawFastForwardFX(Canvas);
	}
	super.PostRender(Canvas);
	return;
}
