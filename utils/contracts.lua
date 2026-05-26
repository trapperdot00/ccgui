--
-- Functions for the validation of function arguments.
--
-- ==== Interface ==== --
--
-- contracts.no_trailing(...) : Throws an error if any parameter is passed.
--                              Helpful for ensuring that a non-variadic function
--                              cannot be called with excess arguments:
--                              Create a new vararg parameter as the last argument,
--                              and pass it to this function.
-- =================== --

local contracts = {}

function contracts.no_trailing(...)
	local excess_count = table.pack(...).n
	if excess_count ~= 0 then
		local ok, info = pcall(debug.getinfo, 3, "nS")
		local func_name
		if ok and info.name and info.name ~= "" and info.what ~= "C" then
			func_name = info.name
		end
		if func_name then
			error(("%d excess argument(s) supplied to '%s'"):format(excess_count, func_name), 3)
		else
			error(("%d excess argument(s) supplied"):format(excess_count, func_name), 3)
		end
	end
end

return contracts
