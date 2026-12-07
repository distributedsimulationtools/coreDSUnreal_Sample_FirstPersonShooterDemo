-- The entity type of a received CIGI entity, as "kind.domain.country.category.subcategory.specific.extra",
-- the form __concatenateEntityType gives a DIS entity type.
--
-- A CIGI IG receives each packet of an entity as an update of its own: the Entity Control, which holds the
-- entity type, and the Entity Position, which does not. A host also sends many positions for one Entity
-- Control. The type is kept for each Entity ID when its Entity Control is received, so that every update of
-- the entity knows it. The scripts of the received updates run on one thread and share this table.

CIGIEntityTypes = CIGIEntityTypes or {}

function __CIGIEntityType(value)
	if not value:exists('EntityID') then
		return nil
	end

	local id = value['EntityID']:toInt()
	if value:exists('EntityControl') then
		local control = value['EntityControl']
		CIGIEntityTypes[id] = control['EntityKind']:toInt() .. "." .. control['EntityDomain']:toInt() .. "." ..
			control['EntityCountryShortEntityType']:toInt() .. "." .. control['EntityCategory']:toInt() .. "." ..
			control['EntitySubcategory']:toInt() .. "." .. control['EntitySpecific']:toInt() .. "." ..
			control['EntityExtra']:toInt()
	end

	return CIGIEntityTypes[id]
end
