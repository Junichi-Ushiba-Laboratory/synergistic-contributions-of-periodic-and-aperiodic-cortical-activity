util_burst = UtilBurst();
vi = VisualizeDataFormalAnalysisSLR();
%%
xl = [14 16];
yl = [-10 10] * 1;
i_sub = 10;
i_run = 2;
close all
util_burst.data = result_all{i_sub, i_run}.eeg;
util_burst.fBOSC = result_all{i_sub, i_run}.fBOSC;
util_burst.cfg = result_all{i_sub, i_run}.cfg;
util_burst.plot_time_series(1);

vi.set_fig(1, 8);
ylim(yl)
xlim(xl)
xticks(xl(1):1:xl(2))
vi.set_position([1 1 171 72]);

cb = colorbar;
cb.Ticks = [8, 10.5 13];
%%
routine_analysis = RoutineAnalysisRestingEEGPostSMRPrep();
% close all
idx_rj_formal = get_idx_rj_formal();
aux_get_ep;
vi = VisualizeDataFormalAnalysisSLR();
ep_dur(idx_rj_formal, :) = [];
vi.figure([1 1 85 77]);
a = vi.notBoxPlot(ep_dur);
vi.pairwiseplot_nbp(a);
vi.moduBoxplot(a, 2, vi.get_color(4, [1:k]));
prj.set_figure('Proportion of SMR')
vi.set_fig(4, 8);
vi.set_position([[1 1 85 77]])
xlim([0.4 2.6])
ylim([0 0.8])
%%

result_t_ep = UtilStat.ttest(ep_dur(:, 1), ep_dur(:, 2))

%%
FMA_pair = [local.demographics.(name_fma_pre{end}), local.demographics.(name_fma_post{end})];
close all
vi.figure;
scatter(ep_dur(:, 1), FMA_pair(:, 1), 12, vi.get_color(4, 1)', 'filled');
hold on;
scatter(ep_dur(:, 2), FMA_pair(:, 2), 12, vi.get_color(4, 2)', 'filled');
%%
in1 = [ep_dur(:, 1); ep_dur(:, 2)];
in2 = [FMA_pair(:, 1); FMA_pair(:, 2)];
idx_sub = [[1:size(FMA_pair, 1)]'; [1:size(FMA_pair, 1)]'];
util_rmcorr = UtilRepeatedMeasuresCorrelation();
result_rmcorr_ep = util_rmcorr.main(in1, in2, idx_sub);
%%
l = util_rmcorr.plot(result_rmcorr_ep);
%%
fcn_set = @(x)set(x, 'LineWidth', 0.5);
arrayfun(fcn_set, l);
%%
vi = VisualizeDataFormalAnalysisSLR();
vi.set_label('Proportion of SMR', 'FMA score');
vi.set_fig(-4, 8);
vi.set_title('');
%%
vi.set_position([1 1 86 86]);
