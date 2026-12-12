Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.FGrenadeWeapon.PostNetBeginPlay'
simulated function PostNetBeginPlay()
{
	local @NULL PC;

	super(P2Weapon).PostNetBeginPlay();
	P = Pawn(Owner);
	PC = PlayerController(P.Controller);
	// End:0x85
	if(__NFUN_130__(__NFUN_130__(P.IsLocallyControlled(), __NFUN_119__(PC, none)), __NFUN_129__(PC.bBehindView)))
	{
		FlashNade = __NFUN_278__(Class'PLInventory.FGrenade');
		AttachToBone(FlashNade, 'Flash');		
	}
	else
	{
		// End:0xBA
		if(__NFUN_119__(Instigator, none))
		{
			// End:0xB3
			if(__NFUN_119__(Instigator.Mesh, none))
			{
				FlashNade.Destroyed();
			}
			FlashNade = none;
		}
	}
	return;
}
