Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.RaptorController.PounceOnTarget.CalcEndGoal'
function CalcEndGoal()
{
	local @NULL LeadPos;

	LeadPos = __NFUN_215__(Attacker.Location, __NFUN_212__(Attacker.Velocity, 0.5555560));
	PounceSpeed = __NFUN_171__(Pawn.GroundSpeed, 1.2500000);
	PounceVect = __NFUN_216__(LeadPos, Pawn.Location);
	// End:0x86
	if(__NFUN_177__(__NFUN_225__(PounceVect), PounceSpeed))
	{
		PounceVect = __NFUN_212__(__NFUN_226__(PounceVect), PounceSpeed);
	}
	SetEndGoal(none, 0.0000000);
	SetEndPoint(LeadPos, 0.0000000);
	return;
}
