Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.JoyMouseInteraction.StaticMoveMouse'
static function StaticMoveMouse()
{
	local @NULL PlayerLocal;

	// End:0x583
	if(__NFUN_154__(int(Action), int(4)))
	{
		Root = UWindowRootWindow(PlayerLocal.Player.InteractionMaster.BaseMenu);
		// End:0x583
		if(__NFUN_132__(Root.__NFUN_281__('MenuShowing'), Root.bAllowJoyMouse))
		{
			OldMouseX = PlayerLocal.OldMouseX;
			OldMouseY = PlayerLocal.OldMouseY;
			UseMouseX = PlayerLocal.UseMouseX;
			UseMouseY = PlayerLocal.UseMouseY;
			MouseX = Root.MouseX;
			MouseY = Root.MouseY;
			NewMouseX = MouseX;
			NewMouseY = MouseY;
			// End:0x2BC
			if(__NFUN_122__(PlayerLocal.ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuMouseX")), "1"))
			{
				DeltaTime = __NFUN_175__(PlayerLocal.Level.TimeSecondsAlways, PlayerLocal.LastMouseTimeX);
				// End:0x1D6
				if(__NFUN_177__(__NFUN_186__(Delta), __NFUN_186__(UseMouseX)))
				{
					// End:0x1B2
					if(__NFUN_132__(__NFUN_130__(__NFUN_176__(Delta, float(0)), __NFUN_177__(UseMouseX, float(0))), __NFUN_130__(__NFUN_177__(Delta, float(0)), __NFUN_176__(UseMouseX, float(0)))))
					{
						UseMouseX = 0.0000000;						
					}
					else
					{
						__NFUN_184__(UseMouseX, __NFUN_171__(__NFUN_171__(__NFUN_171__(DeltaTime, default.XJoyMult), 1.5000000), Delta));
					}					
				}
				else
				{
					UseMouseX = __NFUN_171__(__NFUN_171__(Delta, default.XJoyMult), 1.5000000);
				}
				OldMouseX = __NFUN_171__(__NFUN_171__(Delta, default.XJoyMult), 1.5000000);
				// End:0x22A
				if(__NFUN_178__(__NFUN_171__(__NFUN_186__(Delta), float(10)), default.XDeadZone))
				{
					UseMouseX = 0.0000000;
				}
				// End:0x25F
				if(__NFUN_176__(Delta, float(0)))
				{
					UseMouseX = __NFUN_246__(UseMouseX, __NFUN_171__(__NFUN_171__(Delta, default.XJoyMult), 1.5000000), 0.0000000);					
				}
				else
				{
					UseMouseX = __NFUN_246__(UseMouseX, 0.0000000, __NFUN_171__(__NFUN_171__(Delta, default.XJoyMult), 1.5000000));
				}
				NewMouseX = __NFUN_174__(MouseX, UseMouseX);
				PlayerLocal.LastMouseTimeX = PlayerLocal.Level.TimeSecondsAlways;
			}
			// End:0x494
			if(__NFUN_122__(PlayerLocal.ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuMouseY")), "1"))
			{
				DeltaTime = __NFUN_175__(PlayerLocal.Level.TimeSecondsAlways, PlayerLocal.LastMouseTimeY);
				Delta = __NFUN_169__(Delta);
				// End:0x3AE
				if(__NFUN_177__(__NFUN_186__(Delta), __NFUN_186__(UseMouseY)))
				{
					// End:0x38A
					if(__NFUN_132__(__NFUN_130__(__NFUN_176__(Delta, float(0)), __NFUN_177__(UseMouseY, float(0))), __NFUN_130__(__NFUN_177__(Delta, float(0)), __NFUN_176__(UseMouseY, float(0)))))
					{
						UseMouseY = 0.0000000;						
					}
					else
					{
						__NFUN_184__(UseMouseY, __NFUN_171__(__NFUN_171__(__NFUN_171__(DeltaTime, default.YJoyMult), 1.5000000), Delta));
					}					
				}
				else
				{
					UseMouseY = __NFUN_171__(__NFUN_171__(Delta, default.YJoyMult), 1.5000000);
				}
				OldMouseY = __NFUN_171__(__NFUN_171__(Delta, default.YJoyMult), 1.5000000);
				// End:0x402
				if(__NFUN_178__(__NFUN_171__(__NFUN_186__(Delta), float(10)), default.YDeadZone))
				{
					UseMouseY = 0.0000000;
				}
				// End:0x437
				if(__NFUN_176__(Delta, float(0)))
				{
					UseMouseY = __NFUN_246__(UseMouseY, __NFUN_171__(__NFUN_171__(Delta, default.YJoyMult), 1.5000000), 0.0000000);					
				}
				else
				{
					UseMouseY = __NFUN_246__(UseMouseY, 0.0000000, __NFUN_171__(__NFUN_171__(Delta, default.YJoyMult), 1.5000000));
				}
				NewMouseY = __NFUN_174__(MouseY, UseMouseY);
				PlayerLocal.LastMouseTimeY = PlayerLocal.Level.TimeSecondsAlways;
			}
			// End:0x533
			if(__NFUN_132__(__NFUN_181__(MouseX, NewMouseX), __NFUN_181__(MouseY, NewMouseY)))
			{
				IntMouseX = int(NewMouseX);
				IntMouseY = int(NewMouseY);
				PlayerLocal.ConsoleCommand(__NFUN_168__(__NFUN_168__("SETMOUSE", string(IntMouseX)), string(IntMouseY)));
				UWindowRootWindow(PlayerLocal.Player.InteractionMaster.BaseMenu).MoveMouse(NewMouseX, NewMouseY);
			}
			PlayerLocal.OldMouseX = OldMouseX;
			PlayerLocal.OldMouseY = OldMouseY;
			PlayerLocal.UseMouseX = UseMouseX;
			PlayerLocal.UseMouseY = UseMouseY;
		}
	}
	return;
}
