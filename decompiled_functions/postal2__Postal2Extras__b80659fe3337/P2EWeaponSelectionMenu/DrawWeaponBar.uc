Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EWeaponSelectionMenu.DrawWeaponBar'
simulated function DrawWeaponBar()
{
	local @NULL Canvas;

	// End:0x0B
	if(AreAnyRootWindowsRunning())
	{
		return;
	}
	Canvas.Style = 1;
	Canvas.Font = AmmoFont;
	Canvas.SetDrawColor(255, 255, 255, 255);
	TopLeft.X = GetLeftBound(Canvas);
	CanvasDimensions.X = __NFUN_171__(__NFUN_172__(4.0000000, 3.0000000), Canvas.ClipY);
	CanvasDimensions.Y = Canvas.ClipY;
	BasePos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(WeaponBarPos.X, CanvasDimensions.X));
	BasePos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipY), __NFUN_171__(WeaponBarPos.Y, CanvasDimensions.Y));
	WeaponBoxIncrement = __NFUN_171__(WeaponBoxOffset, CanvasDimensions.X);
	i = 0;
	J0x135:

	// End:0x271 [Loop If]
	if(__NFUN_150__(i, 5))
	{
		Alpha = __NFUN_172__(WeaponSlots[i].SelectedCurTime, SelectedInterpTime);
		SelectedPosOffset.X = __NFUN_171__(FInterpEaseIn(0.0000000, SelectedOffset.X, Alpha, SelectedInterpExponent), CanvasDimensions.X);
		SelectedPosOffset.Y = __NFUN_171__(FInterpEaseIn(0.0000000, SelectedOffset.Y, Alpha, SelectedInterpExponent), CanvasDimensions.Y);
		FinalPos.X = __NFUN_174__(BasePos.X, SelectedPosOffset.X);
		FinalPos.Y = __NFUN_174__(BasePos.Y, SelectedPosOffset.Y);
		InterpScaleOffset = FInterpEaseIn(0.0000000, SelectedScaleOffset, Alpha, SelectedInterpExponent);
		DrawWeaponBox(Canvas, i, WeaponSlots[i].SelectedIndex, FinalPos, InterpScaleOffset);
		__NFUN_184__(BasePos.X, WeaponBoxIncrement);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x135;
	}
	ResetCanvasFontScale(Canvas);
	return;
}
