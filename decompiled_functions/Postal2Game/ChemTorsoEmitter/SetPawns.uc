Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ChemTorsoEmitter.SetPawns'
function SetPawns()
{
	local @NULL CheckP;

	MyPawn = CheckP;
	MyPawn.MyBodyChem = self;
	HurtTime = __NFUN_174__(default.HurtTime, __NFUN_171__(__NFUN_195__(), 0.5000000));
	// End:0x4D
	if(__NFUN_152__(MyPawn.Health, 0))
	{
		bAlreadyDead = true;
	}
	Instigator = Doer;
	return;
}
