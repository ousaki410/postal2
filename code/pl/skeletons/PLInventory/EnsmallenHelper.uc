// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.EnsmallenHelper'
class EnsmallenHelper extends Actor
	notplaceable
	hidecategories(Shadow);

state ShrinkingTarget extends StunningTarget
{
}

defaultproperties
{
	PercentToShrinkTarget=0.5000000
	TimeToShrinkTarget=1.0000000
	bHidden=true
	bBlockZeroExtentTraces=false
	bBlockNonZeroExtentTraces=false
}
