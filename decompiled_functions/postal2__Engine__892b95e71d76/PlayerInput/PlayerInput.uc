Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerInput.PlayerInput'
event PlayerInput()
{
	local float DeltaTime;

	bEdgeForward = __NFUN_131__(bWasForward, __NFUN_177__(Outer.aBaseY, float(0)));
	bEdgeBack = __NFUN_131__(bWasBack, __NFUN_176__(Outer.aBaseY, float(0)));
	bEdgeLeft = __NFUN_131__(bWasLeft, __NFUN_177__(Outer.aStrafe, float(0)));
	bEdgeRight = __NFUN_131__(bWasRight, __NFUN_176__(Outer.aStrafe, float(0)));
	bWasForward = __NFUN_177__(Outer.aBaseY, float(0));
	bWasBack = __NFUN_176__(Outer.aBaseY, float(0));
	bWasLeft = __NFUN_177__(Outer.aStrafe, float(0));
	bWasRight = __NFUN_176__(Outer.aStrafe, float(0));
	FOVScale = __NFUN_171__(Outer.DesiredFOV, 0.0111100);
	MouseScale = __NFUN_171__(MouseSensitivity, FOVScale);
	Outer.aMouseX = SmoothMouse(__NFUN_171__(Outer.aMouseX, MouseScale), DeltaTime, Outer.bXAxis, 0);
	Outer.aMouseY = SmoothMouse(__NFUN_171__(Outer.aMouseY, MouseScale), DeltaTime, Outer.bYAxis, 1);
	__NFUN_182__(Outer.aLookUp, FOVScale);
	__NFUN_182__(Outer.aTurn, FOVScale);
	// End:0x20A
	if(__NFUN_155__(int(Outer.bStrafe), 0))
	{
		__NFUN_184__(Outer.aStrafe, __NFUN_174__(Outer.aBaseX, Outer.aMouseX));		
	}
	else
	{
		__NFUN_184__(Outer.aTurn, __NFUN_174__(__NFUN_171__(Outer.aBaseX, FOVScale), Outer.aMouseX));
	}
	Outer.aBaseX = 0.0000000;
	// End:0x2E0
	if(__NFUN_130__(__NFUN_154__(int(Outer.bStrafe), 0), __NFUN_132__(Outer.bAlwaysMouseLook, __NFUN_155__(int(Outer.bLook), 0))))
	{
		// End:0x2BF
		if(bInvertMouse)
		{
			__NFUN_185__(Outer.aLookUp, Outer.aMouseY);			
		}
		else
		{
			__NFUN_184__(Outer.aLookUp, Outer.aMouseY);
		}		
	}
	else
	{
		__NFUN_184__(Outer.aForward, Outer.aMouseY);
	}
	// End:0x339
	if(__NFUN_155__(int(Outer.bSnapLevel), 0))
	{
		Outer.bCenterView = true;
		Outer.bKeyboardLook = false;		
	}
	else
	{
		// End:0x374
		if(__NFUN_181__(Outer.aLookUp, float(0)))
		{
			Outer.bCenterView = false;
			Outer.bKeyboardLook = true;			
		}
		else
		{
			// End:0x3BE
			if(__NFUN_130__(Outer.bSnapToLevel, __NFUN_129__(Outer.bAlwaysMouseLook)))
			{
				Outer.bCenterView = true;
				Outer.bKeyboardLook = false;
			}
		}
	}
	// End:0x414
	if(__NFUN_155__(int(Outer.bFreeLook), 0))
	{
		Outer.bKeyboardLook = true;
		__NFUN_184__(Outer.aLookUp, __NFUN_171__(__NFUN_171__(0.5000000, Outer.aBaseY), FOVScale));		
	}
	else
	{
		__NFUN_184__(Outer.aForward, Outer.aBaseY);
	}
	Outer.aBaseY = 0.0000000;
	Outer.HandleWalking();
	return;
}
