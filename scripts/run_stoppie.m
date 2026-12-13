%% Run both stoppie models and print overshoot and settling time
% Usage: open MATLAB in the repository root or in scripts/ and run  run_stoppie

here = fileparts(mfilename('fullpath'));
addpath(here);
addpath(fullfile(here, '..', 'models'));

stoppie_parameters;

models = {'stoppie_pid_root_locus', 'stoppie_pid_tuner'};
for k = 1:numel(models)
    fprintf('\n=== %s ===\n', models{k});
    out = sim(models{k});
    try
        logs = out.logsout;
    catch
        logs = [];
    end
    if ~isempty(logs) && logs.numElements > 0
        step_metrics(out);
    else
        fprintf(['No logged signal in this model. To get the metrics, right-click the theta signal,\n' ...
                 'choose "Log Selected Signals" and run again.\n']);
    end
end
