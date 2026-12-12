Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.DynamicShadowInfo.InitSun'
function InitSun()
{
	// End:0x192
	if(__NFUN_119__(Sun1Tex1, none))
	{
		Sun1 = __NFUN_278__(Class'Engine.SUNOBJ');
		Sun1.SetDrawScale(Sun1Size1);
		Sun1.Skins[0] = Sun1Tex1;
		// End:0x86
		if(__NFUN_119__(Sun1Tex2, none))
		{
			Sun2 = __NFUN_278__(Class'Engine.SUNOBJ');
			Sun2.SetDrawScale(Sun1Size2);
			Sun2.Skins[0] = Sun1Tex2;
		}
		// End:0xC9
		if(__NFUN_119__(Sun1Tex3, none))
		{
			Sun3 = __NFUN_278__(Class'Engine.SUNOBJ');
			Sun3.SetDrawScale(Sun1Size3);
			Sun3.Skins[0] = Sun1Tex3;
		}
		// End:0x10C
		if(__NFUN_119__(Sun1Tex4, none))
		{
			Sun4 = __NFUN_278__(Class'Engine.SUNOBJ');
			Sun4.SetDrawScale(Sun1Size4);
			Sun4.Skins[0] = Sun1Tex4;
		}
		// End:0x14F
		if(__NFUN_119__(Sun1Tex5, none))
		{
			Sun5 = __NFUN_278__(Class'Engine.SUNOBJ');
			Sun5.SetDrawScale(Sun1Size5);
			Sun5.Skins[0] = Sun1Tex5;
		}
		// End:0x192
		if(__NFUN_119__(Sun1Tex6, none))
		{
			Sun6 = __NFUN_278__(Class'Engine.SUNOBJ');
			Sun6.SetDrawScale(Sun1Size6);
			Sun6.Skins[0] = Sun1Tex6;
		}
	}
	return;
}
