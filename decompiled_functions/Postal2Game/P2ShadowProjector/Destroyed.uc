Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2ShadowProjector.Destroyed'
function Destroyed()
{
	// End:0x12
	if(__NFUN_119__(ShadowActor, none))
	{
		ShadowActor = none;
	}
	// End:0x43
	if(__NFUN_129__(ShadowTexture.Invalid))
	{
		Level.ObjectPool.FreeObject(ShadowTexture);
	}
	// End:0x5C
	if(__NFUN_119__(ShadowTexture, none))
	{
		ShadowTexture = none;
		ProjTexture = none;
	}
	super(Actor).Destroyed();
	return;
}
