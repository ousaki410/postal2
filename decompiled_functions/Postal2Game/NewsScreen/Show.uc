Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.NewsScreen.Show'
function Show()
{
	local bool bForceWait;

	BackgroundTex = GetGameSingle().GetNewsTexture();
	// End:0xDA
	if(__NFUN_114__(Paper, none))
	{
		Paper = ViewportOwner.Actor.__NFUN_278__(Class'FPSGame.RawActor', ViewportOwner.Actor);
		Paper.SetStaticMesh(PaperMesh);
		Paper.SetDrawType(8);
		Paper.bUnlit = true;
		Paper.Skins.Insert(0, 1);
		Scale.X = 0.2500000;
		Scale.Y = 1.0000000;
		Scale.Z = 0.4500000;
		Paper.SetDrawScale3D(Scale);
	}
	// End:0x105
	if(__NFUN_151__(Paper.Skins.Length, 0))
	{
		Paper.Skins[0] = BackgroundTex;
	}
	bMustWait = bForceWait;
	// End:0x12D
	if(bMustWait)
	{
		BufferCommentTime = __NFUN_171__(2.0000000, default.BufferCommentTime);
	}
	AfterFadeInScreen = 'Spinning';
	Start();
	return;
}
