Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2InventorySelector.PostRender'
function PostRender()
{
	local @NULL Canvas;

	// End:0x0D
	if(__NFUN_129__(bMenuVisible))
	{
		return;
	}
	// End:0x1D
	if(AreAnyRootWindowsRunning())
	{
		HideMenu(true);
	}
	// End:0x6F
	if(bUpdateMouseSelection)
	{
		MouseX = ViewportOwner.WindowsMouseX;
		MouseY = ViewportOwner.WindowsMouseY;
		SelectedItem = -1;
		SelectedLeftArrow = -1;
		SelectedRightArrow = -1;
	}
	Canvas.Reset();
	Canvas.ClipX = float(Canvas.SizeX);
	Canvas.ClipY = float(Canvas.SizeY);
	Canvas.Style = 5;
	Canvas.Font = InvInfoFont;
	Canvas.SetDrawColor(255, 255, 255, 255);
	CanvasScale = __NFUN_172__(Canvas.ClipY, 768.0000000);
	CanvasDimensions.X = __NFUN_171__(__NFUN_172__(4.0000000, 3.0000000), Canvas.ClipY);
	CanvasDimensions.Y = Canvas.ClipY;
	TopLeft.X = __NFUN_174__(__NFUN_171__(GetLeftBound(Canvas), CanvasDimensions.X), __NFUN_171__(CanvasDimensions.X, MenuDrawInfo.pos.X));
	TopLeft.Y = __NFUN_171__(CanvasDimensions.Y, MenuDrawInfo.pos.Y);
	IconXSize = __NFUN_171__(CanvasDimensions.X, __NFUN_172__(MenuDrawInfo.Scale.X, __NFUN_174__(3.0000000, float(IconsPerRow))));
	IconYSize = __NFUN_171__(CanvasDimensions.Y, __NFUN_172__(MenuDrawInfo.Scale.Y, float(4)));
	Canvas.DrawColor = BackgroundColor;
	Canvas.SetPos(TopLeft.X, TopLeft.Y);
	Canvas.__NFUN_466__(BackgroundTex, __NFUN_171__(CanvasDimensions.X, MenuDrawInfo.Scale.X), __NFUN_171__(CanvasDimensions.Y, MenuDrawInfo.Scale.Y), 0.0000000, 0.0000000, float(BackgroundTex.USize), float(BackgroundTex.VSize));
	Canvas.SetDrawColor(255, 255, 255, 255);
	GetP2EUtils().SetDrawingRegion(Canvas, TopLeft.X, TopLeft.Y, __NFUN_171__(CanvasDimensions.X, MenuDrawInfo.Scale.X), __NFUN_171__(CanvasDimensions.X, MenuDrawInfo.Scale.Y));
	i = 0;
	J0x335:

	// End:0x779 [Loop If]
	if(__NFUN_150__(i, 4))
	{
		Canvas.SetDrawColor(255, 255, 255, 255);
		PosX = 1.0000000;
		PosY = __NFUN_171__(IconYSize, float(i));
		Canvas.__NFUN_464__(RowTitle[i], XL, YL);
		__NFUN_184__(PosX, __NFUN_172__(__NFUN_175__(IconXSize, XL), 2.0000000));
		__NFUN_184__(PosY, __NFUN_172__(__NFUN_175__(IconYSize, YL), 2.0000000));
		Canvas.Font = RowHeaderFont;
		Canvas.SetPos(PosX, PosY);
		Canvas.__NFUN_465__(RowTitle[i]);
		PosX = IconXSize;
		PosY = __NFUN_171__(IconYSize, float(i));
		// End:0x4D5
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bUpdateMouseSelection, __NFUN_179__(MouseX, __NFUN_174__(PosX, TopLeft.X))), __NFUN_178__(MouseX, __NFUN_174__(__NFUN_174__(PosX, TopLeft.X), IconXSize))), __NFUN_179__(MouseY, __NFUN_174__(PosY, TopLeft.Y))), __NFUN_178__(MouseY, __NFUN_174__(__NFUN_174__(PosY, TopLeft.Y), IconYSize))))
		{
			SelectedLeftArrow = i;
			HelpTitle = "";
			HelpText = "";
		}
		// End:0x561
		if(__NFUN_154__(SelectedLeftArrow, i))
		{
			// End:0x511
			if(__NFUN_154__(int(bLockLeftArrow[i]), 1))
			{
				Canvas.SetDrawColor(0, 0, 0, 1);				
			}
			else
			{
				Canvas.DrawColor = SelectedColor;
			}
			Canvas.SetPos(PosX, PosY);
			Canvas.DrawPattern(Texture'Engine.WhiteSquareTexture', IconXSize, IconYSize, 1.0000000);
		}
		// End:0x58B
		if(__NFUN_154__(int(bLockLeftArrow[i]), 1))
		{
			Canvas.DrawColor = LockedArrowColor;			
		}
		else
		{
			Canvas.DrawColor = UnlockedArrowColor;
		}
		FitTile(Canvas, LeftArrow, PosX, PosY, IconXSize, IconYSize);
		__NFUN_184__(PosX, __NFUN_171__(IconXSize, float(__NFUN_146__(IconsPerRow, 1))));
		// End:0x681
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bUpdateMouseSelection, __NFUN_179__(MouseX, __NFUN_174__(PosX, TopLeft.X))), __NFUN_178__(MouseX, __NFUN_174__(__NFUN_174__(PosX, TopLeft.X), IconXSize))), __NFUN_179__(MouseY, __NFUN_174__(PosY, TopLeft.Y))), __NFUN_178__(MouseY, __NFUN_174__(__NFUN_174__(PosY, TopLeft.Y), IconYSize))))
		{
			SelectedRightArrow = i;
			HelpTitle = "";
			HelpText = "";
		}
		// End:0x70D
		if(__NFUN_154__(SelectedRightArrow, i))
		{
			// End:0x6BD
			if(__NFUN_154__(int(bLockRightArrow[i]), 1))
			{
				Canvas.SetDrawColor(0, 0, 0, 1);				
			}
			else
			{
				Canvas.DrawColor = SelectedColor;
			}
			Canvas.SetPos(PosX, PosY);
			Canvas.DrawPattern(Texture'Engine.WhiteSquareTexture', IconXSize, IconYSize, 1.0000000);
		}
		// End:0x737
		if(__NFUN_154__(int(bLockRightArrow[i]), 1))
		{
			Canvas.DrawColor = LockedArrowColor;			
		}
		else
		{
			Canvas.DrawColor = UnlockedArrowColor;
		}
		FitTile(Canvas, RightArrow, PosX, PosY, IconXSize, IconYSize);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x335;
	}
	Canvas.SetDrawColor(255, 255, 255, 255);
	i = 0;
	J0x797:

	// End:0xAF6 [Loop If]
	if(__NFUN_150__(i, DisplayItems.Length))
	{
		// End:0xAEC
		if(__NFUN_119__(DisplayItems[i].Inv, none))
		{
			ColPos = __NFUN_147__(__NFUN_146__(2, DisplayItems[i].ColIndex), SelectOffset[DisplayItems[i].RowIndex]);
			// End:0xAEC
			if(__NFUN_130__(__NFUN_153__(ColPos, 2), __NFUN_150__(ColPos, __NFUN_146__(2, IconsPerRow))))
			{
				PosX = __NFUN_171__(IconXSize, float(ColPos));
				PosY = __NFUN_171__(IconYSize, float(DisplayItems[i].RowIndex));
				// End:0x929
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bUpdateMouseSelection, __NFUN_179__(MouseX, __NFUN_174__(PosX, TopLeft.X))), __NFUN_178__(MouseX, __NFUN_174__(__NFUN_174__(PosX, TopLeft.X), IconXSize))), __NFUN_179__(MouseY, __NFUN_174__(PosY, TopLeft.Y))), __NFUN_178__(MouseY, __NFUN_174__(__NFUN_174__(PosY, TopLeft.Y), IconYSize))))
				{
					SelectedItem = i;
					HelpTitle = P2PowerupInv(DisplayItems[i].Inv).PowerupName;
					HelpText = P2PowerupInv(DisplayItems[i].Inv).PowerupDesc;
					bUpdateMouseSelection = false;
				}
				// End:0x99F
				if(__NFUN_154__(SelectedItem, i))
				{
					Canvas.DrawColor = SelectedColor;
					Canvas.SetPos(PosX, PosY);
					Canvas.DrawPattern(Texture'Engine.WhiteSquareTexture', IconXSize, IconYSize, 1.0000000);
					Canvas.SetDrawColor(255, 255, 255, 255);
				}
				FitTile(Canvas, Texture(DisplayItems[i].Inv.Icon), PosX, PosY, IconXSize, IconYSize, 0.7500000);
				// End:0xAEC
				if(__NFUN_130__(__NFUN_177__(P2PowerupInv(DisplayItems[i].Inv).Amount, float(1)), P2PowerupInv(DisplayItems[i].Inv).bDisplayAmount))
				{
					Canvas.Font = InvCountFont;
					Amount = int(P2PowerupInv(DisplayItems[i].Inv).Amount);
					Canvas.__NFUN_464__(string(Amount), XL, YL);
					Canvas.SetPos(__NFUN_175__(__NFUN_174__(PosX, __NFUN_171__(InvCountDrawInfo.pos.X, IconXSize)), XL), __NFUN_175__(__NFUN_174__(PosY, __NFUN_171__(InvCountDrawInfo.pos.Y, IconYSize)), YL));
					Canvas.__NFUN_465__(string(Amount));
				}
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x797;
	}
	// End:0xB4A
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bUpdateMouseSelection, __NFUN_154__(SelectedLeftArrow, -1)), __NFUN_154__(SelectedRightArrow, -1)), __NFUN_154__(SelectedItem, -1)))
	{
		bUpdateMouseSelection = false;
		HelpTitle = "";
		HelpText = "";
	}
	GetP2EUtils().UnsetDrawingRegion(Canvas);
	Canvas.DrawColor = BorderColor;
	Canvas.SetPos(__NFUN_175__(TopLeft.X, float(1)), __NFUN_175__(TopLeft.Y, float(1)));
	Canvas.DrawBox(Canvas, __NFUN_171__(CanvasDimensions.X, MenuDrawInfo.Scale.X), __NFUN_171__(CanvasDimensions.Y, MenuDrawInfo.Scale.Y));
	i = 0;
	J0xBF1:

	// End:0xC60 [Loop If]
	if(__NFUN_150__(i, 4))
	{
		Canvas.SetPos(TopLeft.X, __NFUN_174__(TopLeft.Y, __NFUN_171__(IconYSize, float(__NFUN_146__(i, 1)))));
		Canvas.DrawLine(3, __NFUN_171__(IconXSize, float(__NFUN_146__(IconsPerRow, 3))));
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xBF1;
	}
	TopLeft.X = __NFUN_174__(__NFUN_171__(GetLeftBound(Canvas), CanvasDimensions.X), __NFUN_171__(CanvasDimensions.X, InvDescDrawInfo.pos.X));
	TopLeft.Y = __NFUN_171__(CanvasDimensions.Y, InvDescDrawInfo.pos.Y);
	GetP2EUtils().SetDrawingRegion(Canvas, TopLeft.X, TopLeft.Y, __NFUN_171__(CanvasDimensions.X, InvDescDrawInfo.Scale.X), __NFUN_171__(CanvasDimensions.Y, InvDescDrawInfo.Scale.Y));
	Canvas.Font = InvInfoFont;
	Canvas.__NFUN_464__(HelpTitle, XL, YL);
	Canvas.SetPos(__NFUN_174__(__NFUN_172__(__NFUN_175__(__NFUN_171__(InvDescDrawInfo.Scale.X, CanvasDimensions.X), XL), 2.0000000), float(2)), 2.0000000);
	Canvas.SetDrawColor(0, 0, 0, 255);
	Canvas.__NFUN_465__(HelpTitle);
	Canvas.SetPos(__NFUN_172__(__NFUN_175__(__NFUN_171__(InvDescDrawInfo.Scale.X, CanvasDimensions.X), XL), 2.0000000), 0.0000000);
	Canvas.SetDrawColor(255, 255, 255, 255);
	Canvas.__NFUN_465__(HelpTitle);
	OldYL = YL;
	Canvas.__NFUN_464__(HelpText, XL, YL);
	Canvas.SetPos(__NFUN_174__(__NFUN_172__(__NFUN_175__(__NFUN_171__(InvDescDrawInfo.Scale.X, CanvasDimensions.X), XL), 2.0000000), float(2)), __NFUN_174__(OldYL, float(2)));
	Canvas.SetDrawColor(0, 0, 0, 255);
	Canvas.__NFUN_465__(HelpText);
	Canvas.SetPos(__NFUN_172__(__NFUN_175__(__NFUN_171__(InvDescDrawInfo.Scale.X, CanvasDimensions.X), XL), 2.0000000), OldYL);
	Canvas.SetDrawColor(255, 255, 255, 255);
	Canvas.__NFUN_465__(HelpText);
	GetP2EUtils().UnsetDrawingRegion(Canvas);
	// End:0xFA8
	if(__NFUN_130__(__NFUN_119__(CursorTexture, none), __NFUN_129__(UWindowRootWindow(Master.BaseMenu).bUsingJoystick)))
	{
		Canvas.SetPos(ViewportOwner.WindowsMouseX, ViewportOwner.WindowsMouseY);
		DrawTexture(Canvas, CursorTexture, CursorDrawScale, CanvasScale);
	}
	return;
}
