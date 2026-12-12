Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.DisplayDebug'
simulated function DisplayDebug()
{
	local @NULL Canvas;

	super.DisplayDebug(Canvas, YL, YPos);
	Canvas.SetDrawColor(255, 255, 255);
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Animation Action ", string(AnimAction)), " Status "), string(AnimStatus)));
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Anchor ", string(Anchor)), " Serpentine Dist "), string(SerpentineDist)), " Time "), string(SerpentineTime)));
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	t = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Floor ", string(Floor)), " DesiredSpeed "), string(DesiredSpeed)), " Crouched "), string(bIsCrouched)), " Try to uncrouch "), string(UncrouchTime));
	// End:0x1A8
	if(__NFUN_132__(__NFUN_119__(OnLadder, none), __NFUN_154__(int(Physics), int(11))))
	{
		t = __NFUN_112__(__NFUN_112__(t, " on ladder "), string(OnLadder));
	}
	Canvas.__NFUN_465__(t);
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("EyeHeight ", string(EyeHeight)), " BaseEyeHeight "), string(BaseEyeHeight)), " Physics Anim "), string(bPhysicsAnimUpdate)));
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	// End:0x2BF
	if(__NFUN_114__(Controller, none))
	{
		Canvas.SetDrawColor(255, 0, 0);
		Canvas.__NFUN_465__("NO CONTROLLER");
		__NFUN_184__(YPos, YL);
		Canvas.SetPos(4.0000000, YPos);		
	}
	else
	{
		Controller.DisplayDebug(Canvas, YL, YPos);
	}
	// End:0x33C
	if(__NFUN_114__(Weapon, none))
	{
		Canvas.SetDrawColor(0, 255, 0);
		Canvas.__NFUN_465__("NO WEAPON");
		__NFUN_184__(YPos, YL);
		Canvas.SetPos(4.0000000, YPos);		
	}
	else
	{
		Weapon.DisplayDebug(Canvas, YL, YPos);
	}
	return;
}
