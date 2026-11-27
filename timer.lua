function Timer(object)
    object._every = {}
    object._after = {}
    function object:every(time)
        if object._every[time] == nil then
           	object._every[time] = {timer = 0, flag = false}
        end
        return object._every[time].flag
    end
    function object:after(time, cb)
        object._after[cb] = {timer = 0, time = time}
    end
    function object:update_timers(dt)
        for time, v in pairs(object._every) do
            v.timer = v.timer+dt
            if v.flag then
                v.flag = false
            end
            if v.timer >= time then
                v.flag = true
                v.timer = 0
            end
        end
        for cb, v in pairs(object._after) do
            v.timer = v.timer+dt
            if v.timer >= v.time then
                object._after[cb] = nil
                cb()
            end
        end
    end
end
