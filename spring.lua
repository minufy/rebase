function Spring(object, fields)
    local vel = {}
    for k, _ in pairs(fields) do
        object["spring_"..k] = object[k]
        vel[k] = 0
    end
    function object:update_spring(dt)
        for k, data in pairs(fields) do
            local current = self["spring_"..k]
            local omega = 2*math.pi*data.freq
            local force = (self[k]-current)*(omega^2)
            local damp = vel[k]*(2*data.damp*omega)
            vel[k] = vel[k]+(force-damp)*dt
            self["spring_"..k] = self["spring_"..k]+vel[k]*dt
        end
    end
end
