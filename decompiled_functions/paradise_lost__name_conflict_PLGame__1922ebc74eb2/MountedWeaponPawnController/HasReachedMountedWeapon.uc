Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.HasReachedMountedWeapon'
function HasReachedMountedWeapon()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(MountedWeaponPathNode, none))
	{
		return false;
	}
	return __NFUN_178__(__NFUN_225__(__NFUN_216__(MountedWeaponPathNode.Location, Pawn.Location)), MoveReachedRadius);
	return;
}
