Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.Dying.Landed'
function Landed()
{
	local @NULL HitNormal;

	LandBob = __NFUN_244__(50.0000000, __NFUN_171__(0.0550000, Velocity.Z));
	// End:0x39
	if(__NFUN_154__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		return;
	}
	// End:0x4E
	if(__NFUN_155__(int(Physics), int(14)))
	{
		__NFUN_3970__(0);
	}
	// End:0x65
	if(__NFUN_119__(Shadow, none))
	{
		Shadow.__NFUN_279__();
	}
	return;
}
