Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.GetAngryFromDamage'
function GetAngryFromDamage()
{
	local float DamageIncurred;

	__NFUN_184__(MyPawn.Anger, __NFUN_171__(0.0500000, __NFUN_171__(MyPawn.Temper, DamageIncurred)));
	// End:0x58
	if(__NFUN_177__(MyPawn.Anger, 1.0000000))
	{
		MyPawn.Anger = 1.0000000;
	}
	return;
}
