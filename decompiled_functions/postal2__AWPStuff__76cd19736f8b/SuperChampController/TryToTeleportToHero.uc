Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.SuperChampController.TryToTeleportToHero'
function TryToTeleportToHero()
{
	local @NULL N;

	// End:0x0D
	if(__NFUN_114__(Hero, none))
	{
		return;
	}
	N = Level.NavigationPointList;
	J0x21:

	// End:0x11B [Loop If]
	if(__NFUN_119__(N, none))
	{
		// End:0xF1
		if(__NFUN_119__(PathNode(N), none))
		{
			Dist = __NFUN_225__(__NFUN_216__(N.Location, Hero.Location));
			// End:0xF1
			if(__NFUN_130__(__NFUN_130__(__NFUN_178__(Dist, float(__NFUN_144__(400, 2))), __NFUN_129__(N.__NFUN_532__())), __NFUN_548__(N.Location, Hero.Location)))
			{
				Pawn.__NFUN_267__(N.Location);
				// End:0xF1
				if(__NFUN_217__(Pawn.Location, N.Location))
				{
					bSuccess = true;
				}
			}
		}
		// End:0x104
		if(bSuccess)
		{
			__NFUN_113__('RunToHero');
			// [Explicit Break]
			goto J0x11B;
		}
		N = N.nextNavigationPoint;
		// [Loop Continue]
		goto J0x21;
	}
	J0x11B:

	return;
}
