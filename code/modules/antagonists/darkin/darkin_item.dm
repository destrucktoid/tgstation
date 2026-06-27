/datum/component/darkin_item_component
	name = "generic_darkin"
	desc = "You shouldn't see this."
	icon_state = "nucleardisk"
	max_integrity = 250
	armor_type = /datum/armor/disk_nuclear
	resistance_flags = INDESTRUCTIBLE | LAVA_PROOF | FIRE_PROOF | ACID_PROOF
	icon = 'icons/obj/anomaly.dmi'
	abstract_type = /obj/item
	blocks_emissive = EMISSIVE_BLOCK_GENERIC
	burning_particles = /particles/smoke/burning/small
	pass_flags_self = PASSITEM
	interaction_flags_atom = INTERACT_ATOM_UI_INTERACT

	var/mob/living/carbon/current_darkin_item_mob
	var/mob/living/carbon/original_darkin_item_mob

	var/obj/item/parent_item

/datum/component/darkin_item_component/Initialize(MobWhoIsBeingBoundToTheWeapon)
	. = ..()
	current_darkin_item_mob = MobWhoIsBeingBoundToTheWeapon
	original_darkin_item_mob = MobWhoIsBeingBoundToTheWeapon
