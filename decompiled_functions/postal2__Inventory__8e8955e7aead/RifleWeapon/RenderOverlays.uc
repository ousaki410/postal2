Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleWeapon.RenderOverlays'
simulated event RenderOverlays()
{
	local @NULL Canvas;

	// End:0x0D
	if(__NFUN_114__(Instigator, none))
	{
		return;
	}
	bNoHudReticle = false;
	// End:0x3B
	if(__NFUN_132__(__NFUN_129__(bZoomed), __NFUN_281__('Zooming')))
	{
		super(P2Weapon).RenderOverlays(Canvas);		
	}
	else
	{
		bNoHudReticle = true;
		PlayerOwner = PlayerController(Instigator.Controller);
		FixedClipX = PlayerOwner.GetFourByThreeResolution(Canvas);
		offsetX = __NFUN_172__(__NFUN_175__(Canvas.ClipX, FixedClipX), float(2));
		Scale = __NFUN_172__(FixedClipX, float(1024));
		Canvas.Style = 1;
		Canvas.SetPos(0.0000000, 0.0000000);
		Canvas.DrawRect(BlackBackground, __NFUN_174__(offsetX, float(10)), Canvas.ClipY);
		Canvas.SetPos(__NFUN_175__(__NFUN_174__(FixedClipX, offsetX), float(10)), 0.0000000);
		Canvas.DrawRect(BlackBackground, __NFUN_174__(offsetX, float(10)), Canvas.ClipY);
		ULength = float(SniperReticleCorner.USize);
		VLength = float(SniperReticleCorner.VSize);
		Canvas.SetPos(offsetX, 0.0000000);
		Canvas.__NFUN_466__(SniperReticleCorner, __NFUN_172__(FixedClipX, float(2)), float(__NFUN_145__(Canvas.SizeY, 2)), 0.0000000, 0.0000000, __NFUN_169__(ULength), __NFUN_169__(VLength));
		Canvas.SetPos(__NFUN_172__(Canvas.ClipX, float(2)), 0.0000000);
		Canvas.__NFUN_466__(SniperReticleCorner, __NFUN_172__(FixedClipX, float(2)), float(__NFUN_145__(Canvas.SizeY, 2)), 0.0000000, 0.0000000, ULength, __NFUN_169__(VLength));
		Canvas.SetPos(offsetX, __NFUN_172__(Canvas.ClipY, float(2)));
		Canvas.__NFUN_466__(SniperReticleCorner, __NFUN_172__(FixedClipX, float(2)), float(__NFUN_145__(Canvas.SizeY, 2)), 0.0000000, 0.0000000, __NFUN_169__(ULength), VLength);
		Canvas.SetPos(__NFUN_172__(Canvas.ClipX, float(2)), __NFUN_172__(Canvas.ClipY, float(2)));
		Canvas.__NFUN_466__(SniperReticleCorner, __NFUN_172__(FixedClipX, float(2)), float(__NFUN_145__(Canvas.SizeY, 2)), 0.0000000, 0.0000000, ULength, VLength);
		ULength = float(SniperReticleCenter.USize);
		VLength = float(SniperReticleCenter.VSize);
		Canvas.SetPos(__NFUN_174__(offsetX, __NFUN_171__(Scale, float(10))), __NFUN_171__(Scale, float(10)));
		Canvas.__NFUN_466__(SniperReticleCenter, FixedClipX, float(Canvas.SizeY), 0.0000000, 0.0000000, ULength, VLength);
		// End:0x463
		if(__NFUN_177__(FullScreenAlpha, float(0)))
		{
			Canvas.Style = 5;
			Canvas.SetDrawColor(255, 255, 255, byte(FullScreenAlpha));
			Canvas.SetPos(0.0000000, 0.0000000);
			Canvas.__NFUN_466__(BlackBackground, float(Canvas.SizeX), float(Canvas.SizeY), 0.0000000, 0.0000000, 1.0000000, 1.0000000);
		}
		Canvas.Style = 1;
	}
	return;
}
