Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.DrawCrossHair'
simulated function DrawCrossHair()
{
	local @NULL Canvas;

	// End:0x133
	if(__NFUN_129__(bNoHudReticle))
	{
		p2p = P2Player(Instigator.Controller);
		// End:0x133
		if(__NFUN_130__(__NFUN_119__(ReticleTexture, none), __NFUN_119__(p2p, none)))
		{
			// End:0x57
			if(__NFUN_181__(ReticleSize, float(0)))
			{
				UseScale = ReticleSize;				
			}
			else
			{
				UseScale = P2HUD(p2p.myHUD).Scale;
			}
			Canvas.Style = 5;
			Canvas.DrawColor = ReticleColor;
			CrossHair = ReticleTexture;
			Canvas.SetPos(__NFUN_175__(__NFUN_172__(Canvas.ClipX, float(2)), __NFUN_171__(UseScale, float(__NFUN_145__(CrossHair.USize, 2)))), __NFUN_175__(__NFUN_172__(Canvas.ClipY, float(2)), __NFUN_171__(UseScale, float(__NFUN_145__(CrossHair.VSize, 2)))));
			Canvas.DrawIcon(CrossHair, UseScale);
		}
	}
	return;
}
