Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponAttachment.Destroyed'
simulated function Destroyed()
{
	UpdatePawnAttachment(true);
	// End:0x4E
	if(__NFUN_119__(MuzzleFlash3rd, none))
	{
		// End:0x3B
		if(__NFUN_119__(Pawn(Owner), none))
		{
			Pawn(Owner).DetachFromBone(MuzzleFlash3rd);
		}
		MuzzleFlash3rd.__NFUN_279__();
		MuzzleFlash3rd = none;
	}
	SwapCatOff();
	super(Actor).Destroyed();
	return;
}
