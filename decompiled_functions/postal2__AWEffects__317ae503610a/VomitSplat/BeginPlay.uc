Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:419 Names Offset:64 Exports Count:241 Exports Offset:71915 Imports Count:134 Imports Offset:70757
GUID:9D588C1345378DD43ECD38BEEB3320DA
Generations Count:1
Performing command: 'obj decompile AWEffects.VomitSplat.BeginPlay'
simulated function BeginPlay()
{
	local int usecount;

	super(Actor).BeginPlay();
	usecount = __NFUN_167__(5);
	ProjTexture = TexSprites[usecount];
	// End:0x73
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
	{
		UseScale = __NFUN_174__(__NFUN_171__(sizerange, __NFUN_195__()), sizestart);
		SetDrawScale(UseScale);
	}
	return;
}
