Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ViewFlash'
function ViewFlash()
{
	local float DeltaTime;

	Delta = __NFUN_244__(0.1000000, DeltaTime);
	goalscale = __NFUN_174__(__NFUN_174__(1.0000000, DesiredFlashScale), ConstantGlowScale);
	goalFog = __NFUN_215__(DesiredFlashFog, ConstantGlowFog);
	// End:0x89
	if(__NFUN_119__(Pawn, none))
	{
		__NFUN_184__(goalscale, Pawn.HeadVolume.ViewFlash.X);
		__NFUN_223__(goalFog, Pawn.HeadVolume.ViewFog);
	}
	__NFUN_185__(DesiredFlashScale, __NFUN_171__(__NFUN_171__(DesiredFlashScale, float(2)), Delta));
	__NFUN_224__(DesiredFlashFog, __NFUN_212__(__NFUN_212__(DesiredFlashFog, float(2)), Delta));
	__NFUN_184__(FlashScale.X, __NFUN_171__(__NFUN_171__(__NFUN_174__(__NFUN_175__(goalscale, FlashScale.X), InstantFlash), float(10)), Delta));
	__NFUN_223__(FlashFog, __NFUN_212__(__NFUN_212__(__NFUN_215__(__NFUN_216__(goalFog, FlashFog), InstantFog), float(10)), Delta));
	InstantFlash = 0.0000000;
	InstantFog = vect(0.0000000, 0.0000000, 0.0000000);
	// End:0x155
	if(__NFUN_177__(FlashScale.X, 0.9810000))
	{
		FlashScale.X = 1.0000000;
	}
	FlashScale = __NFUN_213__(FlashScale.X, vect(1.0000000, 1.0000000, 1.0000000));
	// End:0x198
	if(__NFUN_176__(FlashFog.X, 0.0190000))
	{
		FlashFog.X = 0.0000000;
	}
	// End:0x1BC
	if(__NFUN_176__(FlashFog.Y, 0.0190000))
	{
		FlashFog.Y = 0.0000000;
	}
	// End:0x1E0
	if(__NFUN_176__(FlashFog.Z, 0.0190000))
	{
		FlashFog.Z = 0.0000000;
	}
	return;
}
