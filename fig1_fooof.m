addpath('../')
prj = Project(6);
util_fooof = UtilFOOOF();
vi = VisualizeDataFormalAnalysisSLR();
info_foi = [];
info_ap = [];
close all

for i_pair = 1:numel(is_pair)
    pre = result_all{is_pair(i_pair), 1};
    post = result_all{is_pair(i_pair), 2};
    k = 2; sz_fig = [256 402 1395 420];

    info_foi_ = [pre.info_foi; post.info_foi];
    info_foi = cat(3, info_foi, info_foi_);

    info_ap_ = [pre.result_fooof.aperiodic_params(end), ...
                    post.result_fooof.aperiodic_params(end)];
    info_ap = cat(1, info_ap, info_ap_);
end

info_foi_ = NaN(2, 3, size(result_all, 1));
info_foi_(:, :, is_pair) = info_foi;
info_foi = info_foi_;

info_ap_ = NaN(size(result_all, 1), 2);
info_ap_(is_pair, :) = info_ap;
info_ap = info_ap_;
%%

close all
info_foi_ = sq(info_foi(:, 2, :))';
info_ap_ = info_ap;

flag_nan = isnan(info_foi_);
idx_rj_nan = [];
idx_rj_vis = [];
idx_rj_nan = find(any(flag_nan, 2));
% idx_rj_vis = [4];
% idx_rj_vis = [2,3,15,18];
idx_rj = [idx_rj_formal] %;idx_rj_nan;idx_rj_vis];
info_foi_(flag_nan) = 0;
info_foi_(idx_rj, :) = [];

vi.figure;
a = vi.notBoxPlot(info_foi_);
vi.pairwiseplot_nbp(a);
vi.moduBoxplot(a, 6, vi.get_color(2, [1, 2]));
prj.set_figure('Periodic peak (IAF)')

set(gcf, 'toolbar', 'none');
xticklabels({'Before'; 'After'});
% vi.set_position([1 1 45 100]);
vi.set_fig(4, 8);
ylim([0 1.3])
xlim([0.4 2.6])
vi.set_position([1 1 90 100]);
%
info_ap_ = info_ap;
info_ap_(idx_rj, :) = [];
vi.figure;
a = vi.notBoxPlot(info_ap_);
vi.pairwiseplot_nbp(a);
vi.moduBoxplot(a, 6, vi.get_color(3, [1, 2]));
prj.set_figure('Aperiodic exponent');
vi.set_fig(4, 8);
set(gcf, 'toolbar', 'none');
xticklabels({'Before'; 'After'});
xlim([0.4 2.6])
vi.set_position([1 1 90 100]);
%%
out_foi = UtilStat.ttest(info_foi_(:, 1), info_foi_(:, 2))
% out_foi = UtilStat.signrank(info_foi_(:,1),info_foi_(:,2))
out_ap = UtilStat.ttest(info_ap_(:, 1), info_ap_(:, 2))
