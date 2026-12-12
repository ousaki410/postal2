Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.AssessAttacker.SetupShoutGetDown'
function SetupShoutGetDown()
{
	local bool ReturnValue;

	ShoutPos = __NFUN_215__(__NFUN_213__(float(1000), __NFUN_226__(__NFUN_216__(Attacker.Location, MyPawn.Location))), MyPawn.Location);
	bSaidGetDown = true;
	return ShoutGetDown(ShoutPos);
	return;
}
