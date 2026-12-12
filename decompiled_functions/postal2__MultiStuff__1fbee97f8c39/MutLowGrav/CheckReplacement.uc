Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:570 Names Offset:64 Exports Count:242 Exports Offset:81079 Imports Count:412 Imports Offset:77399
GUID:082F2B314BF23459F6B366A67DFE0B03
Generations Count:1
Performing command: 'obj decompile MultiStuff.MutLowGrav.CheckReplacement'
function CheckReplacement()
{
	local @NULL Other;

	pv = PhysicsVolume(Other);
	// End:0x49
	if(__NFUN_119__(pv, none))
	{
		pv.Gravity.Z = __NFUN_245__(pv.Gravity.Z, GravityZ);
	}
	return true;
	return;
}
