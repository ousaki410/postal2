Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawCrossHair'
simulated function DrawCrossHair()
{
	local @NULL Canvas;

	// End:0x24
	if(__NFUN_119__(PawnOwner, none))
	{
		Weap = P2Weapon(PawnOwner.Weapon);
	}
	bDrawCrosshair = __NFUN_130__(__NFUN_130__(__NFUN_119__(Weap, none), __NFUN_129__(bHideHUD)), __NFUN_130__(__NFUN_114__(OurPlayer.ViewTarget, OurPlayer.Pawn), __NFUN_132__(__NFUN_129__(OurPlayer.bBehindView), OurPlayer.ThirdPersonView)));
	// End:0xBB
	if(__NFUN_130__(__NFUN_129__(OurPlayer.bForceCrosshair), __NFUN_132__(AreAnyRootWindowsRunning(), __NFUN_129__(bDrawCrosshair))))
	{
		return;
	}
	// End:0x225
	if(bForced)
	{
		// End:0x109
		if(__NFUN_130__(__NFUN_119__(Weap, none), Weap.ReticleColor != Weap.ReticleDefaultColor))
		{
			ReticleColor = Weap.ReticleColor;
		}
		// End:0x135
		if(__NFUN_154__(OurPlayer.ReticleGroup, 0))
		{
			ReticleColor = OurPlayer.GetReticleColor();			
		}
		else
		{
			ReticleColor = OurPlayer.GetReticleColor2();
		}
		CrossHair = OurPlayer.GetReticleTexture();
		UseScale = OurPlayer.ReticleSize;
		Canvas.Style = 5;
		Canvas.DrawColor = ReticleColor;
		Canvas.SetPos(__NFUN_175__(__NFUN_172__(Canvas.ClipX, float(2)), __NFUN_171__(UseScale, float(__NFUN_145__(CrossHair.USize, 2)))), __NFUN_175__(__NFUN_172__(Canvas.ClipY, float(2)), __NFUN_171__(UseScale, float(__NFUN_145__(CrossHair.VSize, 2)))));
		Canvas.DrawIcon(CrossHair, UseScale);		
	}
	else
	{
		Weap.DrawCrossHair(Canvas);
	}
	return;
}
