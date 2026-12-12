Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawPlayerWantedStatus'
simulated function DrawPlayerWantedStatus()
{
	local @NULL Canvas;

	// End:0x381
	if(__NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none))
	{
		radiopct = P2GameInfoSingle(Level.Game).TheGameState.CopsWantPlayer();
		// End:0x255
		if(__NFUN_177__(radiopct, float(0)))
		{
			Canvas.Style = 2;
			Canvas.DrawColor = DefaultIconColor;
			UseTex = Texture(WantedIcon);
			backgroundPosX = __NFUN_175__(__NFUN_171__(IconPos[WantedIndex].X, Canvas.ClipX), __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 2))));
			backgroundPosY = __NFUN_175__(__NFUN_171__(IconPos[WantedIndex].Y, CanvasHeight), __NFUN_171__(Scale, float(__NFUN_145__(UseTex.VSize, 2))));
			Canvas.SetPos(backgroundPosX, backgroundPosY);
			Canvas.DrawIcon(UseTex, Scale);
			Canvas.Style = 2;
			UseTex = Texture(WantedBar);
			BarH = float(UseTex.VSize);
			BarW = __NFUN_171__(__NFUN_171__(radiopct, 0.7010000), float(Texture(WantedIcon).USize));
			Canvas.SetPos(__NFUN_174__(backgroundPosX, __NFUN_171__(__NFUN_171__(float(Texture(WantedIcon).USize), Scale), 0.1600000)), __NFUN_174__(backgroundPosY, __NFUN_171__(__NFUN_171__(float(Texture(WantedIcon).VSize), Scale), 0.8600000)));
			Canvas.__NFUN_466__(UseTex, __NFUN_171__(Scale, BarW), __NFUN_171__(Scale, BarH), 0.0000000, 0.0000000, float(UseTex.USize), float(UseTex.VSize));
		}
		myweap = P2Weapon(PawnOwner.Weapon);
		// End:0x381
		if(__NFUN_130__(__NFUN_119__(myweap, none), myweap.GetCopHints(str1, str2)))
		{
			// End:0x30C
			if(__NFUN_123__(str1, ""))
			{
				MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 7)))), __NFUN_171__(__NFUN_174__(IconPos[WantedIndex].Y, WantedTextPos[0].Y), CanvasHeight), str1, 0, true, 1);
			}
			// End:0x381
			if(__NFUN_123__(str2, ""))
			{
				MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 7)))), __NFUN_171__(__NFUN_174__(IconPos[WantedIndex].Y, WantedTextPos[1].Y), CanvasHeight), str2, 0, true, 1);
			}
		}
	}
	return;
}
