Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.AllocateSprites'
function AllocateSprites()
{
	local int Num;

	Base = SpritesNextUnused;
	ReqLen = __NFUN_146__(SpritesNextUnused, Num);
	// End:0x46
	if(__NFUN_151__(ReqLen, Sprites.Length))
	{
		Sprites.Insert(Sprites.Length, __NFUN_147__(ReqLen, Sprites.Length));
	}
	__NFUN_161__(SpritesNextUnused, Num);
	i = Base;
	J0x5D:

	// End:0xC7 [Loop If]
	if(__NFUN_150__(i, SpritesNextUnused))
	{
		Sprites[i].Tex = none;
		Sprites[i].X = 0.0000000;
		Sprites[i].Y = 0.0000000;
		Sprites[i].Status = 0;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x5D;
	}
	return Base;
	return;
}
