util_fooof = UtilFOOOF();
% run main.m before 
i_sub = 10;
i_run = 2;

sig_eeg = result_all{i_sub,i_run}.eeg.trial{1};
sig_eeg_ssd = result_all_ssd{i_sub,i_run}.eeg.trial{1};

fs = result_all{i_sub,i_run}.eeg.fsample;
t = 1/fs:1/fs:numel(sig_eeg)/fs;
%
xl = [14 16];
yl = [-10 10]*1;
close all
vi.figure([1 1 160 60]);
vi.plot(t,sig_eeg);
vi.set_fig(1,8);
ylim(yl)
xlim(xl)
xticks(xl(1):1:xl(2))
vi.set_label('','')

vi.figure([1 220 160 60]);
vi.plot(t,sig_eeg_ssd);
vi.set_fig(1,8);
xticks(xl(1):1:xl(2))
ylim(yl)
xlim(xl)
vi.set_label('Time [s]','')
%%
close all
vi.figure([1 90 102 60]);
util_fooof.plot(result_all{i_sub,i_run}.result_fooof);
vi.set_fig(4,8);
ylim([-2.5 0])
xlim([3 35])
legend off
pbaspect([1 0.8 0.7])

vi.figure([1 90 102 60]);
util_fooof.plot(result_all_ssd{i_sub,i_run}.result_fooof);
vi.set_fig(4,8);
ylim([-2.5 0])
xlim([3 35])
legend off
pbaspect([1 0.8 0.7])