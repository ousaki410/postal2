Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AIController.DisplayDebug'
function DisplayDebug()
{
	local @NULL Canvas;

	super.DisplayDebug(Canvas, YL, YPos);
	Canvas.DrawColor.B = 255;
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("     Skill ", string(Skill)), " NAVIGATION MoveTarget "), GetItemName(string(MoveTarget))), " PendingMover "), string(PendingMover)), " MoveTimer "), string(MoveTimer)), false);
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__("     Destination ", string(Destination)), " Focus "), GetItemName(string(Focus))), false);
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__("     RouteGoal ", GetItemName(string(RouteGoal))), " RouteDist "), string(RouteDist)), false);
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	i = 0;
	J0x1A9:

	// End:0x23C [Loop If]
	if(__NFUN_150__(i, 16))
	{
		// End:0x201
		if(__NFUN_114__(RouteCache[i], none))
		{
			// End:0x1FB
			if(__NFUN_151__(i, 5))
			{
				t = __NFUN_112__(__NFUN_112__(t, "--"), GetItemName(string(RouteCache[__NFUN_147__(i, 1)])));
			}
			// [Explicit Break]
			goto J0x23C;
			// [Explicit Continue]
			goto J0x232;
		}
		// End:0x232
		if(__NFUN_150__(i, 5))
		{
			t = __NFUN_112__(__NFUN_112__(t, GetItemName(string(RouteCache[i]))), "-");
		}
		J0x232:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1A9;
	}
	J0x23C:

	Canvas.__NFUN_465__(__NFUN_112__("     RouteCache: ", t), false);
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	return;
}
