Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.xDeathMessage.GetString'
static function GetString()
{
	local @NULL P;

	// End:0x13
	if(__NFUN_114__(Class<DamageType>(OptionalObject), none))
	{
		return "";
	}
	// End:0x2C
	if(__NFUN_114__(RelatedPRI_2, none))
	{
		VictimName = default.SomeoneString;		
	}
	else
	{
		VictimName = RelatedPRI_2.PlayerName;
	}
	// End:0x7E
	if(__NFUN_154__(Switch, 1))
	{
		return Class'Engine.GameInfo'.static.ParseKillMessage(KillerName, VictimName, Class<DamageType>(OptionalObject).static.SuicideMessage(RelatedPRI_2));
	}
	// End:0x97
	if(__NFUN_114__(RelatedPRI_1, none))
	{
		KillerName = default.SomeoneString;		
	}
	else
	{
		KillerName = RelatedPRI_1.PlayerName;
	}
	return Class'Engine.GameInfo'.static.ParseKillMessage(KillerName, VictimName, Class<DamageType>(OptionalObject).static.DeathMessage(RelatedPRI_1, RelatedPRI_2));
	return;
}
