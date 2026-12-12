Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.ThrowWeapon'
exec function ThrowWeapon()
{
	// End:0x16
	if(__NFUN_119__(Level.Pauser, none))
	{
		return;
	}
	// End:0x23
	if(__NFUN_114__(Pawn, none))
	{
		return;
	}
	// End:0x37
	if(Pawn.PressingFire())
	{
		return;
	}
	// End:0x52
	if(__NFUN_114__(P2Weapon(Pawn.Weapon), none))
	{
		return;
	}
	ServerThrowWeapon();
	return;
}
