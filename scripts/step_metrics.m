function info = step_metrics(out)
%STEP_METRICS Overshoot, settling time, rise time and peak time of the pitch angle.
%   info = STEP_METRICS(out) takes the Simulink output object of a run in which
%   the pitch angle theta is the first logged signal (Signal Logging enabled).
%
%   Example:
%       stoppie_parameters
%       out  = sim('stoppie_pid_root_locus');
%       info = step_metrics(out);

    sig      = out.logsout.get(1);
    time     = sig.Values.Time;
    response = sig.Values.Data;

    info = stepinfo(response, time);

    fprintf('Rise time:     %.4f s\n', info.RiseTime);
    fprintf('Settling time: %.4f s\n', info.SettlingTime);
    fprintf('Overshoot:     %.2f %%\n', info.Overshoot);
    fprintf('Peak time:     %.4f s\n', info.PeakTime);
end
