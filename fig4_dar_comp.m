table_var = readtable('./SLR_raw.csv');
name_var = table_var.Properties.VariableNames';
data = table_var.Variables;

dar_ipsi = find(contains(name_var, 'ipsi') & contains(name_var, 'DAR'));
dar_ipsi = data(:, dar_ipsi);
dar_ctra = find(contains(name_var, 'ctra') & contains(name_var, 'DAR'));
dar_ctra = data(:, dar_ctra);

%%
dar_cmp = {dar_ipsi; dar_ctra};
close all

for i_cmp = 1:2
    vi.figure;
    a = vi.notBoxPlot(dar_cmp{i_cmp});
    vi.pairwiseplot_nbp(a);
    vi.moduBoxplot(a, 6, vi.get_color(1, [1, 2]));
    vi.set_label('', 'DAR');
    set(gcf, 'toolbar', 'none');
    xticklabels({'Before'; 'After'});
    vi.set_fig(4, 8);
    % ylim([0 1.3])
    xlim([0.4 2.6])
    vi.set_position([1 1 90 100]);
end
