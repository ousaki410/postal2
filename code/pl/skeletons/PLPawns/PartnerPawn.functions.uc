// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PartnerPawn.ChunkUp

simulated function ChunkUp()
{
	local int Damage;

	return;
}

// obj decompile PLPawns.PartnerPawn.Died

function Died()
{
	local @NULL Killer;

	return;
}

// obj decompile PLPawns.PartnerPawn.DissociateHead

simulated function DissociateHead()
{
	local bool bDestroyHead;

	return;
}

// obj decompile PLPawns.PartnerPawn.EvaluateWeapons

function EvaluateWeapons()
{
	return;
}

// obj decompile PLPawns.PartnerPawn.ExplodeHead

function ExplodeHead()
{
	local @NULL HitLocation;

	return;
}

// obj decompile PLPawns.PartnerPawn.Notify_StartPuking

simulated function Notify_StartPuking()
{
	return;
}

// obj decompile PLPawns.PartnerPawn.PlayDialog_AcceptCommand

function PlayDialog_AcceptCommand()
{
	return;
}

// obj decompile PLPawns.PartnerPawn.PlayDialog_Attack

function PlayDialog_Attack()
{
	// End:0x43
	if(__NFUN_177__(Level.TimeSeconds, SayTime))
	{
		SayTime = __NFUN_174__(Level.TimeSeconds, Say(myDialog.lSeesEnemy, true));
	}
	return;
}

// obj decompile PLPawns.PartnerPawn.PlayDialog_GetHit

function PlayDialog_GetHit()
{
	// End:0x43
	if(__NFUN_177__(Level.TimeSeconds, SayTime))
	{
		SayTime = __NFUN_174__(Level.TimeSeconds, Say(myDialog.lGotHit, true));
	}
	return;
}

// obj decompile PLPawns.PartnerPawn.PlayDialog_Idle

function PlayDialog_Idle()
{
	return;
}

// obj decompile PLPawns.PartnerPawn.PopOffHead

function PopOffHead()
{
	local @NULL HitLocation;

	return;
}

// obj decompile PLPawns.PartnerPawn.PossessedBy

function PossessedBy()
{
	local @NULL C;

	super(PersonPawn).PossessedBy(C);
	GroundSpeed = __NFUN_171__(default.GroundSpeed, PartnerSpeedScale);
	BaseMovementRate = __NFUN_171__(default.BaseMovementRate, PartnerSpeedScale);
	return;
}

// obj decompile PLPawns.PartnerPawn.SetProtesting

function SetProtesting()
{
	local bool bSet;

	return;
}

// obj decompile PLPawns.PartnerPawn.StartPuking

function StartPuking()
{
	local int newpuketype;

	return;
}

// obj decompile PLPawns.PartnerPawn.TakeDamage

function TakeDamage()
{
	local int Damage;

	__NFUN_161__(PartnerDamage, Damage);
	// End:0x41
	if(__NFUN_119__(Controller, none))
	{
		Controller.NotifyTakeHit(instigatedBy, HitLocation, __NFUN_143__(Damage), DamageType, Momentum);
	}
	return;
}
