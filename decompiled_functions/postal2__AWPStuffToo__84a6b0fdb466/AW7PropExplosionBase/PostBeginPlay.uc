Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:174 Names Offset:64 Exports Count:53 Exports Offset:30327 Imports Count:52 Imports Offset:29875
GUID:7497647048C998DCDDC695B678459E96
Generations Count:1
Performing command: 'obj decompile AWPStuffToo.AW7PropExplosionBase.PostBeginPlay'
function PostBeginPlay()
{
	// End:0x20
	if(__NFUN_119__(Pawn(Owner), none))
	{
		Instigator = Pawn(Owner);
	}
	super(Explosion).PostBeginPlay();
	return;
}
