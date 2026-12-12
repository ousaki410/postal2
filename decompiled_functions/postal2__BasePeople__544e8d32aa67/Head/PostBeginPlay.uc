Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.PostBeginPlay'
function PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	// End:0x44
	if(__NFUN_130__(__NFUN_119__(Mesh, none), __NFUN_119__(Skins[0], none)))
	{
		Setup(Mesh, Skins[0], vect(1.0000000, 1.0000000, 1.0000000), AmbientGlow);
	}
	MyAnimalClass = Class<AnimalPawn>(DynamicLoadObject(AnimalClassString, Class'Core.Class'));
	return;
}
