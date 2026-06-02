local = LocalStrokeLongitudinal();
table_var = readtable('./SLR_raw.csv');
name_var = table_var.Properties.VariableNames';
data = table_var.Variables;

name_var_ = name_var(1:end - 2);
head = extractBefore(name_var_, '_');
suffixes = local.get_suffixes(name_var_);
middle = local.get_middle(name_var_);

head = head(1:2:end);
suffixes = suffixes(1:2:end);
list_var = cellfun(@(x, y)[x, '_', y], head, suffixes, 'UniformOutput', false);

%%
close all
vi = VisualizeDataFormalAnalysisSLR();
idx_FMA = find(contains(name_var, 'FMA'));
FMA = reshape(data(:, idx_FMA), [], 1);
idx_sub = [[1:41], [1:41]]';
num_var = numel(head);
result_rmcorr_all = [];
util_rmcorr = UtilRepeatedMeasuresCorrelation();

for i_var = 1:num_var
    idx_var = find(contains(name_var_, suffixes{i_var}) & contains(name_var_, head{i_var}));
    data_ = reshape(data(:, idx_var), [], 1);

    result_rmcorr_ = util_rmcorr.main(data_, FMA, idx_sub);
    result_rmcorr_.name_pair = [list_var(i_var); {'FMA'}];
    result_rmcorr_all = [result_rmcorr_all; result_rmcorr_];

    if contains(head{i_var}, 'Aperiodic')
        label_y = 'Aperiodic exponent';
        idx_col = 3;
    elseif contains(head{i_var}, 'Periodic')
        label_y = 'Periodic peak at IAF';
        idx_col = 2;
    elseif contains(head{i_var}, 'fBOSC')
        label_y = 'Proportion of SMR';
        idx_col = 4;
    else
        label_y = 'DAR';
        idx_col = 1;
    end

    vi.figure([1 1 89 100]);
    scatter(data_(1:end / 2), FMA(1:end / 2), 12, vi.get_color(idx_col, 1)', 'filled');
    hold on;
    scatter(data_(1 + end / 2:end), FMA(1 + end / 2:end), 12, vi.get_color(idx_col, 2)', 'filled');

    if result_rmcorr_.pval < 0.05
        l = util_rmcorr.plot(result_rmcorr_);
        l = arrayfun(@(x)set(x, 'LineWidth', 0.5), l, 'UniformOutput', false);
    end

    vi.set_title('');
    vi.set_fig(4, 8);
    vi.set_label(label_y, 'FMA-UE score')
end
