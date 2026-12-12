Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.HandleStuckPlayer'
function HandleStuckPlayer()
{
	local int ForceUnstuck;

	__NFUN_232__(__NFUN_112__(__NFUN_112__(string(self), " ERROR! PLAYER WAS STUCK here: "), string(Pawn.Location)));
	oldloc = Pawn.Location;
	Pawn.Velocity.X = 0.0000000;
	Pawn.Velocity.Y = 0.0000000;
	Pawn.Velocity.Z = 0.0000000;
	closedist = StuckCheckRadius;
	// End:0x170
	foreach __NFUN_310__(Class'Engine.PathNode', pn, StuckCheckRadius, oldloc)
	{
		usedist = __NFUN_225__(__NFUN_216__(pn.Location, oldloc));
		// End:0x16F
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(LastUnstuckPoint, pn), __NFUN_176__(usedist, closedist)), __NFUN_129__(pn.bBlocked)))
		{
			UseLoc = pn.Location;
			__NFUN_184__(UseLoc.Z, __NFUN_172__(Pawn.CollisionHeight, float(2)));
			// End:0x16F
			if(Pawn.__NFUN_267__(UseLoc))
			{
				closedist = usedist;
				savepn = pn;
			}
		}		
	}	
	// End:0x1DE
	if(__NFUN_119__(savepn, none))
	{
		Pawn.ClientMessage(StuckText2);
		StuckCheckRadius = 2048.0000000;
		LastUnstuckPoint = savepn;
		__NFUN_232__(__NFUN_112__(__NFUN_112__(string(self), " UNsticking player--warping him to "), string(savepn)));		
	}
	else
	{
		__NFUN_232__(__NFUN_112__(string(self), " UNsticking warp failed"));
		__NFUN_184__(StuckCheckRadius, float(2048));
		// End:0x233
		if(__NFUN_130__(__NFUN_151__(ForceUnstuck, 0), __NFUN_150__(ForceUnstuck, 10)))
		{
			HandleStuckPlayer(__NFUN_146__(ForceUnstuck, 1));
		}
	}
	return;
}
