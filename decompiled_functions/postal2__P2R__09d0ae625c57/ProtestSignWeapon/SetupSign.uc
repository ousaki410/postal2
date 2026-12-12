Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:281 Names Offset:64 Exports Count:98 Exports Offset:32794 Imports Count:166 Imports Offset:31327
GUID:6B0DB2D945E09F9F2BBD13987A2BFE8B
Generations Count:1
Performing command: 'obj decompile P2R.ProtestSignWeapon.SetupSign'
function SetupSign()
{
	local @NULL ProtestSkin;

	// End:0x4D
	if(__NFUN_119__(ProtestSkin, none))
	{
		// End:0x2C
		if(__NFUN_119__(A, none))
		{
			A.Skins[0] = ProtestSkin;
		}
		// End:0x4D
		if(__NFUN_119__(ThirdPersonActor, none))
		{
			ThirdPersonActor.Skins[0] = ProtestSkin;
		}
	}
	return;
}
