Keyframe = {}
Keyframe.__index = Keyframe

function Keyframe.new(object)
    local self = setmetatable({}, Keyframe)
    self.object = object
    self.timer = 0
    self.playing = false
    self.prev_values = {}
    self.frames = {}
    self.frame_i = 1
    return self
end

function Keyframe:add(time, values, data)
    data = data or {}
    data.time = time
    data.values = values
    table.insert(self.frames, data)
end

function Keyframe:clear()
    self.frames = {}
end

function Keyframe:play()
	self.playing = true
end

function Keyframe:stop()
	self.timer = 0
	self.frame_i = 1
	self.playing = false
end

function Keyframe:pause()
	self.playing = false
end

function Keyframe:update(dt)
    if self.playing then
   	    self.timer = self.timer+dt
        local current_frame = self.frames[self.frame_i]
        local prev_frame = self.frames[self.frame_i-1]
        if prev_frame and current_frame.ease then
            local t = (self.timer-prev_frame.time)/(current_frame.time-prev_frame.time)
            t = math.clamp(t, 0, 1)
            for k, v in pairs(current_frame.values) do
                self.object[k] = self.prev_values[k]+(v-self.prev_values[k])*current_frame.ease(t)
            end
        end
        if self.timer >= current_frame.time then
            self.prev_values = {}
            for k, v in pairs(current_frame.values) do
                self.prev_values[k] = self.object[k]
                if current_frame.ease == nil then
                    self.prev_values[k] = v
                    self.object[k] = v
                end
            end
            if current_frame.cb then
                current_frame.cb()
            end
            if self.frame_i == #self.frames then
                self:stop()
            else
                self.frame_i = self.frame_i+1
            end
        end
    end
end

return Keyframe
