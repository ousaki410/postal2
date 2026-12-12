Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponAttachment.SwapCatOff'
simulated function SwapCatOff()
{
	// End:0x47
	if(__NFUN_119__(CatSilencer3rd, none))
	{
		// End:0x34
		if(__NFUN_119__(Pawn(Owner), none))
		{
			Pawn(Owner).DetachFromBone(CatSilencer3rd);
		}
		CatSilencer3rd.__NFUN_279__();
		CatSilencer3rd = none;
	}
	return;
}
