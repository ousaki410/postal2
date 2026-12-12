Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponAttachment.Adjust'
simulated function Adjust()
{
	local int Person;

	EffectLocationOffset[Person] = __NFUN_215__(EffectLocationOffset[Person], Adjustment);
	// End:0x5B
	if(__NFUN_154__(Person, 0))
	{
		__NFUN_231__(__NFUN_112__("#### New 3rd Person Offset: ", string(EffectLocationOffset[Person])));		
	}
	else
	{
		__NFUN_231__(__NFUN_112__("#### New 1st Person Offset: ", string(EffectLocationOffset[Person])));
	}
	return;
}
