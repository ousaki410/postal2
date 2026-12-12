Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWDude.CutLimb'
function CutLimb()
{
	local @NULL cutme;

	// End:0x47
	if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
	{
		__NFUN_161__(P2GameInfoSingle(Level.Game).TheGameState.LimbsHacked, int(1.0000000));
	}
	// End:0x86
	if(__NFUN_130__(__NFUN_119__(P2BloodWeapon(Weapon), none), __NFUN_150__(int(cutme.MyRace), int(7))))
	{
		P2BloodWeapon(Weapon).DrewBlood();
	}
	return;
}
