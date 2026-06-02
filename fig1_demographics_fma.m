local = LocalStrokeLongitudinal();

name_fma_pre = local.name_demographics(contains(local.name_demographics, 'FMA') & contains(local.name_demographics, 'Pre'));
name_fma_post = local.name_demographics(contains(local.name_demographics, 'FMA') & contains(local.name_demographics, 'Post'));
num_type = numel(name_fma_pre);
return;
%%
vi = VisualizeDataFormalAnalysisSLR();
close all
list_yl = [0 40; 0 10; 0 14; 0 8; 0 70];

for i_type = 1:num_type
    fma_prepost = [local.demographics.(name_fma_pre{i_type}), local.demographics.(name_fma_post{i_type})];
    vi.figure([1 1 45 100]);
    a = vi.notBoxPlot(fma_prepost);
    vi.moduBoxplot(a, 6, vi.get_color(4, i_type));
    vi.pairwiseplot_nbp(a);
    vi.set_fig(4, 8);
    vi.set_position([1 1 45 100]);
    set(gcf, 'toolbar', 'none');
    xticklabels({'Before'; 'After'});
    xlim([0.4 2.6])
    ylim(list_yl(i_type, :))
    name_fma = extractAfter(name_fma_pre{i_type}, '_');
    name_fma = os.clean_name(name_fma, 99);
    vi.set_label('', name_fma)
end
