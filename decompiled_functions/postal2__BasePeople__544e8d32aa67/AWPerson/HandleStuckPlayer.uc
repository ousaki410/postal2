Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.HandleStuckPlayer'
function HandleStuckPlayer()
{
	local @NULL pn;

	__NFUN_232__(__NFUN_112__(__NFUN_112__(string(self), " ERROR! NPC WAS STUCK here: "), string(Location)));
	oldloc = Location;
	closedist = StuckCheckRadius;
	// End:0xFE
	foreach __NFUN_310__(Class'Engine.PathNode', pn, StuckCheckRadius, oldloc)
	{
		usedist = __NFUN_225__(__NFUN_216__(pn.Location, oldloc));
		// End:0xFD
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(LastUnstuckPoint, pn), __NFUN_176__(usedist, closedist)), __NFUN_129__(pn.bBlocked)))
		{
			UseLoc = pn.Location;
			__NFUN_184__(UseLoc.Z, __NFUN_172__(CollisionHeight, float(2)));
			// End:0xFD
			if(__NFUN_267__(UseLoc))
			{
				closedist = usedist;
				savepn = pn;
			}
		}		
	}	
	// End:0x155
	if(__NFUN_119__(savepn, none))
	{
		StuckCheckRadius = 2048.0000000;
		LastUnstuckPoint = savepn;
		__NFUN_232__(__NFUN_112__(__NFUN_112__(string(self), " UNsticking NPC--warping him to "), string(savepn)));		
	}
	else
	{
		__NFUN_232__(__NFUN_112__(string(self), " UNsticking warp failed"));
		__NFUN_184__(StuckCheckRadius, float(2048));
	}
	return;
}
