Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.BloodMachineGunSplat.BeginPlay'
simulated function BeginPlay()
{
	local int usecount;

	super(Actor).BeginPlay();
	usecount = __NFUN_167__(5);
	ProjTexture = BloodSprites[usecount];
	// End:0x73
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
	{
		UseScale = __NFUN_174__(__NFUN_171__(sizerange, __NFUN_195__()), sizestart);
		SetDrawScale(UseScale);
	}
	return;
}
