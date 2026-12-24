// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u
// Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeaponPawnController'
class MountedWeaponPawnController extends P2EAIController
	hidecategories(Shadow);

state FireAtEnemyMounted
	{
	}

defaultproperties
{
		ThinkInterval=0.1000000
		MoveReachedRadius=64.0000000
		AnimBlendTime=0.1000000
		EnemyAbandonRadius=3072.0000000
		NormalFireInterval=0.2000000
		FireDuration=(Min=5.0000000,Max=6.0000000)
		TrackingDuration=(Min=2.0000000,Max=3.0000000)
		MountedWeaponAttachOffset=(X=-57.0000000,Y=0.0000000,Z=-13.0000000)
		PathNotFoundThreshold=10
		VisionFOV=90.0000000
		VisionRange=1024.0000000
	}
