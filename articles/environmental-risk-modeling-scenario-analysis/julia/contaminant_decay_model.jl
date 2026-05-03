# Contaminant Decay Model
#
# Educational Julia example for first-order decay.
# Real contaminant fate and transport work requires validated models,
# site-specific data, and professional interpretation.

function concentration_after_time(initial_concentration, decay_rate, time)
    return initial_concentration * exp(-decay_rate * time)
end

initial = 100.0
decay_rate = 0.08
times = 0:1:20

for t in times
    println((time=t, concentration=concentration_after_time(initial, decay_rate, t)))
end
