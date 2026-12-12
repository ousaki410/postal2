Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Teleporter.Touch'
simulated function Touch()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_129__(bEnabled))
	{
		return;
	}
	// End:0x1B0
	if(__NFUN_130__(Other.bCanTeleport, __NFUN_242__(Other.PreTeleport(self), false)))
	{
		// End:0xCC
		if(__NFUN_132__(__NFUN_153__(__NFUN_126__(URL, "/"), 0), __NFUN_153__(__NFUN_126__(URL, "#"), 0)))
		{
			// End:0xC9
			if(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(Role), int(ROLE_Authority)), __NFUN_119__(Pawn(Other), none)), Pawn(Other).IsHumanControlled()))
			{
				Level.Game.SendPlayer(PlayerController(Pawn(Other).Controller), URL);
			}			
		}
		else
		{
			// End:0x12B
			foreach __NFUN_304__(Class'Engine.Teleporter', D)
			{
				// End:0x12A
				if(__NFUN_130__(__NFUN_124__(string(D.Tag), URL), __NFUN_119__(D, self)))
				{
					Dest[i] = D;
					__NFUN_165__(i);
					// End:0x12A
					if(__NFUN_151__(i, 16))
					{
						// End:0x12B
						break;
					}
				}				
			}			
			i = __NFUN_167__(i);
			// End:0x1B0
			if(__NFUN_119__(Dest[i], none))
			{
				// End:0x16F
				if(Other.__NFUN_303__('Pawn'))
				{
					Other.PlayTeleportEffect(false, true);
				}
				Dest[i].Accept(Other, self);
				// End:0x1B0
				if(__NFUN_119__(Pawn(Other), none))
				{
					TriggerEvent(Event, self, Pawn(Other));
				}
			}
		}
	}
	return;
}
