Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawHealthAndArmor'
simulated function DrawHealthAndArmor()
{
	local @NULL Canvas;

	UseHealth = PawnOwner.GetHealthPercent();
	UseArmor = PawnOwner.GetArmorPercent();
	Canvas.Style = 2;
	Canvas.DrawColor = DefaultIconColor;
	UseTex = Texture(SectionBackground[1]);
	backgroundPosX = __NFUN_175__(__NFUN_171__(IconPos[HealthIndex].X, Canvas.ClipX), __NFUN_171__(Scale, float(__NFUN_145__(UseTex.USize, 2))));
	backgroundPosY = __NFUN_175__(__NFUN_171__(__NFUN_174__(IconPos[HealthIndex].Y, 0.0220000), CanvasHeight), __NFUN_171__(Scale, float(__NFUN_145__(UseTex.VSize, 2))));
	Canvas.SetPos(backgroundPosX, backgroundPosY);
	Canvas.DrawIcon(Texture(SectionBackground[1]), Scale);
	Canvas.Style = 2;
	// End:0x146
	if(__NFUN_151__(UseHealth, 100))
	{
		HealthColor = 100;		
	}
	else
	{
		HealthColor = UseHealth;
	}
	// End:0x179
	if(__NFUN_130__(__NFUN_154__(UseHealth, 0), __NFUN_151__(PawnOwner.Health, 0)))
	{
		UseHealth = 1;
	}
	// End:0x1C1
	if(__NFUN_177__(OurPlayer.CatnipUseTime, float(0)))
	{
		Canvas.SetDrawColor(byte(__NFUN_146__(int(155), HealthColor)), byte(__NFUN_146__(int(55), __NFUN_144__(HealthColor, 2))), 0);		
	}
	else
	{
		Canvas.SetDrawColor(byte(__NFUN_146__(int(155), HealthColor)), byte(__NFUN_146__(int(55), __NFUN_144__(HealthColor, 2))), byte(__NFUN_146__(int(55), __NFUN_144__(HealthColor, 2))));
	}
	UseTex = Texture(HeartIcon);
	UseScale = __NFUN_172__(64.0000000, float(UseTex.VSize));
	HeartW = __NFUN_174__(float(UseTex.USize), __NFUN_175__(__NFUN_171__(__NFUN_171__(HeartPumpSizeX, UseScale), float(UseTex.USize)), float(__NFUN_145__(UseTex.USize, 4))));
	HeartH = __NFUN_174__(float(UseTex.VSize), __NFUN_175__(__NFUN_171__(__NFUN_171__(HeartPumpSizeY, UseScale), float(UseTex.VSize)), float(__NFUN_145__(UseTex.VSize, 4))));
	Canvas.SetPos(__NFUN_175__(__NFUN_174__(backgroundPosX, __NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[1]).USize), Scale), float(2))), __NFUN_171__(Scale, __NFUN_172__(HeartW, float(2)))), __NFUN_175__(__NFUN_174__(backgroundPosY, __NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[1]).VSize), Scale), 2.5000000)), __NFUN_171__(Scale, __NFUN_172__(HeartH, float(2)))));
	Canvas.__NFUN_466__(UseTex, __NFUN_171__(Scale, HeartW), __NFUN_171__(Scale, HeartH), 0.0000000, 0.0000000, float(UseTex.USize), float(UseTex.VSize));
	MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(backgroundPosX, __NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[1]).USize), Scale), 1.2500000)), __NFUN_174__(backgroundPosY, __NFUN_174__(__NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[1]).VSize), Scale), 1.5000000), 0.0400000)), __NFUN_112__("", string(UseHealth)), 2,, 1);
	// End:0x5DF
	if(__NFUN_151__(UseArmor, 0))
	{
		Canvas.Style = 2;
		Canvas.DrawColor = DefaultIconColor;
		Canvas.SetPos(__NFUN_175__(backgroundPosX, __NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[1]).USize), Scale), 16.0000000)), __NFUN_174__(backgroundPosY, __NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[1]).VSize), Scale), 2.4000001)));
		UseScale = __NFUN_172__(64.0000000, float(OurPlayer.HudArmorIcon.VSize));
		Canvas.DrawIcon(OurPlayer.HudArmorIcon, __NFUN_171__(__NFUN_171__(Scale, 0.6000000), UseScale));
		MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_175__(backgroundPosX, __NFUN_175__(__NFUN_172__(__NFUN_171__(__NFUN_171__(float(Texture(SectionBackground[1]).USize), UseScale), Scale), 16.0000000), __NFUN_172__(__NFUN_171__(__NFUN_171__(__NFUN_171__(float(OurPlayer.HudArmorIcon.USize), UseScale), Scale), 0.6000000), 2.0000000))), __NFUN_174__(backgroundPosY, __NFUN_174__(__NFUN_172__(__NFUN_171__(float(Texture(SectionBackground[1]).VSize), Scale), 1.4000000), 0.0500000)), __NFUN_112__("", string(UseArmor)), 1,, 2);
	}
	return;
}
