Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.PossessedBy'
function PossessedBy()
{
	local @NULL C;

	// End:0x8A
	if(__NFUN_119__(C, none))
	{
		// End:0x36
		if(C.bIsPlayer)
		{
			GroundSpeed = default.GroundSpeed;
			BaseMovementRate = default.BaseMovementRate;			
		}
		else
		{
			// End:0x66
			if(bAuthorityFigure)
			{
				GroundSpeed = __NFUN_171__(0.9200000, default.GroundSpeed);
				BaseMovementRate = __NFUN_171__(0.9200000, default.BaseMovementRate);				
			}
			else
			{
				GroundSpeed = __NFUN_171__(0.9000000, default.GroundSpeed);
				BaseMovementRate = __NFUN_171__(0.9000000, default.BaseMovementRate);
			}
		}
	}
	super(Pawn).PossessedBy(C);
	return;
}
