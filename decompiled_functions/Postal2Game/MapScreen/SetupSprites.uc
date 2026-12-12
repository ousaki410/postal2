Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.SetupSprites'
function SetupSprites()
{
	local int i;

	SpritesNextUnused = 0;
	ErrandNameBase = AllocateSprites(Day.NumErrands());
	ErrandLocBase = AllocateSprites(Day.NumErrands());
	ErrandLocCrossBase = AllocateSprites(Day.NumErrands());
	CrossoutBase = AllocateSprites(Day.NumErrands());
	i = 0;
	J0x7A:

	// End:0x397 [Loop If]
	if(__NFUN_150__(i, Day.NumErrands()))
	{
		Sprites[__NFUN_146__(ErrandNameBase, i)].Tex = Day.GetErrandName(i);
		Sprites[__NFUN_146__(ErrandNameBase, i)].X = ErrandPositions[i].X;
		Sprites[__NFUN_146__(ErrandNameBase, i)].Y = ErrandPositions[i].Y;
		Sprites[__NFUN_146__(ErrandNameBase, i)].Status = 0;
		Sprites[__NFUN_146__(ErrandLocBase, i)].Tex = Day.GetErrandLocation(i, X, Y);
		Sprites[__NFUN_146__(ErrandLocBase, i)].X = X;
		Sprites[__NFUN_146__(ErrandLocBase, i)].Y = Y;
		Sprites[__NFUN_146__(ErrandLocBase, i)].Status = 0;
		Sprites[__NFUN_146__(ErrandLocCrossBase, i)].Tex = Day.GetErrandLocationCrossout(i, X, Y);
		Sprites[__NFUN_146__(ErrandLocCrossBase, i)].X = X;
		Sprites[__NFUN_146__(ErrandLocCrossBase, i)].Y = Y;
		Sprites[__NFUN_146__(ErrandLocCrossBase, i)].Status = 0;
		Sprites[__NFUN_146__(CrossoutBase, i)].Tex = CrossoutTex[i];
		Sprites[__NFUN_146__(CrossoutBase, i)].X = ErrandPositions[i].X;
		Sprites[__NFUN_146__(CrossoutBase, i)].Y = ErrandPositions[i].Y;
		Sprites[__NFUN_146__(CrossoutBase, i)].Status = 0;
		// End:0x38D
		if(__NFUN_130__(__NFUN_130__(Day.IsErrandActive(i), Day.IsErrandComplete(i)), __NFUN_129__(__NFUN_130__(__NFUN_154__(int(Mode), int(2)), __NFUN_154__(i, CrossOutErrand)))))
		{
			// End:0x356
			if(__NFUN_119__(Sprites[__NFUN_146__(ErrandNameBase, i)].Tex, none))
			{
				Sprites[__NFUN_146__(CrossoutBase, i)].Status = 2;
			}
			// End:0x38D
			if(__NFUN_119__(Sprites[__NFUN_146__(ErrandLocCrossBase, i)].Tex, none))
			{
				Sprites[__NFUN_146__(ErrandLocCrossBase, i)].Status = 2;
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x7A;
	}
	i = 0;
	J0x39E:

	// End:0x41D [Loop If]
	if(__NFUN_150__(i, gs.RevealedErrands.Length))
	{
		// End:0x413
		if(__NFUN_154__(gs.RevealedErrands[i].Day, DayIndex))
		{
			j = gs.RevealedErrands[i].Errand;
			Sprites[__NFUN_146__(ErrandNameBase, j)].Status = 2;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x39E;
	}
	i = 0;
	J0x424:

	// End:0x4C0 [Loop If]
	if(__NFUN_150__(i, gs.RevealedLocationTex.Length))
	{
		// End:0x4B6
		if(__NFUN_154__(gs.RevealedLocationTex[i].Day, DayIndex))
		{
			j = gs.RevealedLocationTex[i].Errand;
			// End:0x4B6
			if(__NFUN_119__(Sprites[__NFUN_146__(ErrandLocBase, j)].Tex, none))
			{
				Sprites[__NFUN_146__(ErrandLocBase, j)].Status = 2;
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x424;
	}
	// End:0x770
	if(__NFUN_151__(gs.CurrentHaters.Length, 0))
	{
		HaterDesBase = AllocateSprites(gs.CurrentHaters.Length);
		HaterPicBase = AllocateSprites(gs.CurrentHaters.Length);
		i = 0;
		J0x512:

		// End:0x717 [Loop If]
		if(__NFUN_150__(i, gs.CurrentHaters.Length))
		{
			Sprites[__NFUN_146__(HaterDesBase, i)].Status = 0;
			// End:0x5FB
			if(__NFUN_255__(gs.CurrentHaters[i].DesTex, 'None'))
			{
				Sprites[__NFUN_146__(HaterDesBase, i)].Tex = Texture(DynamicLoadObject(string(gs.CurrentHaters[i].DesTex), Class'Engine.Texture'));
				Sprites[__NFUN_146__(HaterDesBase, i)].X = HaterDesPositions[i].X;
				Sprites[__NFUN_146__(HaterDesBase, i)].Y = HaterDesPositions[i].Y;
			}
			Sprites[__NFUN_146__(HaterPicBase, i)].Status = 0;
			// End:0x6CB
			if(__NFUN_255__(gs.CurrentHaters[i].PicTex, 'None'))
			{
				Sprites[__NFUN_146__(HaterPicBase, i)].Tex = Texture(DynamicLoadObject(string(gs.CurrentHaters[i].PicTex), Class'Engine.Texture'));
				Sprites[__NFUN_146__(HaterPicBase, i)].X = HaterPicPositions[i].X;
				Sprites[__NFUN_146__(HaterPicBase, i)].Y = HaterPicPositions[i].Y;
			}
			// End:0x70D
			if(__NFUN_154__(int(gs.CurrentHaters[i].Revealed), 1))
			{
				Sprites[__NFUN_146__(HaterPicBase, i)].Status = 2;
				__NFUN_165__(RevealedHaters);
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x512;
		}
		HaterTitleBase = AllocateSprites(1);
		Sprites[HaterTitleBase].Tex = HateTitleTex;
		Sprites[HaterTitleBase].X = HateTitlePosition.X;
		Sprites[HaterTitleBase].Y = HateTitlePosition.Y;
	}
	return;
}
