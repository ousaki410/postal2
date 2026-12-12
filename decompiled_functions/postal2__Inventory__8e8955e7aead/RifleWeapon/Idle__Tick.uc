Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleWeapon.Idle.Tick'
simulated function Tick()
{
	local float DeltaTime;

	FadeTick(DeltaTime);
	// End:0x64
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfo(Level.Game), none), P2GameInfo(Level.Game).IsCinematic()), bZoomed))
	{
		ExitZoomMode();
		FinishZoomExit();
		__NFUN_113__('Idle');
	}
	// End:0x244
	if(__NFUN_114__(P2GameInfoSingle(Level.Game), none))
	{
		// End:0x244
		if(__NFUN_155__(int(Level.NetMode), int(NM_Client)))
		{
			// End:0x244
			if(__NFUN_130__(bZoomed, __NFUN_119__(PlayerController(Instigator.Controller), none)))
			{
				__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
				StartTrace = __NFUN_215__(Instigator.Location, Instigator.EyePosition());
				EndTrace = __NFUN_215__(StartTrace, __NFUN_213__(TestTraceDist, X));
				TestTarget = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
				// End:0x173
				if(__NFUN_130__(__NFUN_119__(MyTarget, none), __NFUN_119__(TestTarget, MyTarget)))
				{
					MyTarget.ClientSniperViewingMe(P2Pawn(Owner), false);
					MyTarget = none;
				}
				// End:0x18A
				if(__NFUN_119__(MyTarget, none))
				{
					__NFUN_184__(TargetTime, DeltaTime);
				}
				// End:0x203
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(TestTarget, MyTarget), __NFUN_119__(P2Pawn(TestTarget), none)), __NFUN_119__(PlayerController(Pawn(TestTarget).Controller), none)))
				{
					MyTarget = P2Pawn(TestTarget);
					MyTarget.ClientSniperViewingMe(P2Pawn(Owner), true);
					TargetTime = DeltaTime;					
				}
				else
				{
					// End:0x244
					if(__NFUN_130__(__NFUN_119__(MyTarget, none), __NFUN_177__(TargetTime, 2.0000000)))
					{
						TargetTime = 0.0000000;
						MyTarget.ClientSniperViewingMe(P2Pawn(Owner), true);
					}
				}
			}
		}
	}
	return;
}
