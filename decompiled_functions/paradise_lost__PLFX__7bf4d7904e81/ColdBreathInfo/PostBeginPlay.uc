Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.ColdBreathInfo.PostBeginPlay'
event PostBeginPlay()
{
	local @NULL P;

	// End:0xAF
	foreach __NFUN_313__(Class'Postal2Game.P2MoCapPawn', P)
	{
		// End:0x4F
		if(__NFUN_130__(__NFUN_119__(P.Controller, none), P.Controller.bIsPlayer))
		{
			UseClass = BreathClassDude;			
		}
		else
		{
			UseClass = BreathClass;
		}
		E = __NFUN_278__(UseClass, P,, P.Location, P.Rotation);
		// End:0xAE
		if(__NFUN_119__(E, none))
		{
			P.AttachToBone(E, 'MALE01 head');
		}		
	}	
	return;
}
