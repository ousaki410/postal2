Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:281 Names Offset:64 Exports Count:98 Exports Offset:32794 Imports Count:166 Imports Offset:31327
GUID:6B0DB2D945E09F9F2BBD13987A2BFE8B
Generations Count:1
Performing command: 'obj decompile P2R.ProtestSignWeapon.Destroyed'
simulated function Destroyed()
{
	super(Weapon).Destroyed();
	// End:0x2F
	if(__NFUN_119__(A, none))
	{
		DetachFromBone(A);
		A.__NFUN_279__();
		A = none;
	}
	return;
}
