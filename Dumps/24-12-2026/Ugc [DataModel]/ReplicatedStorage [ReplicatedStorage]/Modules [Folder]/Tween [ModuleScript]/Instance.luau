-- Decompiled with Potassium's decompiler.

return {
    Tween = function(p1, p2, p3, p4, p5, p6) -- Line: 3, Name: Tween
        local TweenInfo_new_ret = TweenInfo.new(p4 or 1, p5 or Enum.EasingStyle.Linear, p6 or Enum.EasingDirection.InOut, 0, false, 0);
        game:GetService("TweenService"):Create(p2, TweenInfo_new_ret, p3):Play();
    end
};