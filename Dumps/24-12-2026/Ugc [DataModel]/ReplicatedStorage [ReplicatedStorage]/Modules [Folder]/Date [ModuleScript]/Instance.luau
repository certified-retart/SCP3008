-- Decompiled with Potassium's decompiler.

local u1 = {
    WeekDays = { "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday" },
    Months = { "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December" }
};

function u1.GetWeekDay() -- Line: 28
    -- upvalues: u1 (copy)
    local os_date_ret = os.date("!*t");

    return u1.WeekDays[os_date_ret.wday];
end;

function u1.GetWeekDayInt(p2) -- Line: 33
    -- upvalues: u1 (copy)
    return u1.WeekDays[p2];
end;

function u1.GetTimeInWordFormat(p3) -- Line: 38
    if p3 >= 86400 then
        return string.format("%i days, %i hours, %i minutes, %i seconds", p3 / 3600 / 24, p3 / 3600 % 24, p3 / 60 % 60, p3 % 60);
    end;

    if p3 >= 3600 then
        return string.format("%i hours, %i minutes, %i seconds", p3 / 60 / 60 % 24, p3 / 60 % 60, p3 % 60);
    end;

    if p3 >= 60 then
        return string.format("%i minutes, %i seconds", p3 / 60 % 60, p3 % 60);
    end;

    return string.format("%i seconds", p3);
end;

function u1.GetTimeInDateFormat(p4: number) -- Line: 50
    if p4 >= 86400 then
        return string.format("%02id %02ih %02im %02s", p4 / 3600 / 24, p4 / 3600 % 24, p4 / 60 % 60, p4 % 60);
    end;

    if p4 >= 3600 then
        return string.format("%02ih %02im %02is", p4 / 3600 % 24, p4 / 60 % 60, p4 % 60);
    end;

    if p4 >= 60 then
        return string.format("%02im %02is", p4 / 60 % 60, p4 % 60);
    end;

    return string.format("%02is", p4 % 60);
end;

function u1.GetTimeInClockFormat(p5: number) -- Line: 62
    if p5 >= 86400 then
        return string.format("%02i:%02i:%02i:%02i", p5 / 3600 / 24, p5 / 3600 % 24, p5 / 60 % 60, p5 % 60);
    end;

    if p5 >= 3600 then
        return string.format("%02i:%02i:%02i", p5 / 3600 % 24, p5 / 60 % 60, p5 % 60);
    end;

    return string.format("%02i:%02i", p5 / 60 % 60, p5 % 60);
end;

return u1;