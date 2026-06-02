table_var = readtable('./SLR_raw.csv');
name_var = table_var.Properties.VariableNames';
data = table_var.Variables;
%%
name_var_ = name_var(1:end - 2);
head = extractBefore(name_var_, '_');
suffixes = local.get_suffixes(name_var_);
middle = local.get_middle(name_var_);

head = head(1:2:end);
suffixes = suffixes(1:2:end);
list_var = cellfun(@(x, y)[x, '_', y], head, suffixes, 'UniformOutput', false);

data_diff = diff(data, 1, 2);
data_diff = data_diff(:, 1:2:end);
data_diff(:, 1) = data_diff(:, 1) .* data_diff(:, 2);
%%
list_corr = [];
num_var = numel(list_var);

for i_var = 1:num_var
    result_corr = UtilStat.corr(data_diff(:, i_var), data_diff(:, end), 0);
    list_corr = [list_corr; result_corr];

    if result_corr.p_corr < 0.05
        %%
        fprintf('%s-> %s\n', list_var{i_var}, UtilStat.printCorr(result_corr));
        %
        vi.figure([1 1 89 100]);
        scatter(data_diff(:, i_var), data_diff(:, end), 12, vi.get_color(1, 1)', 'filled');
        hold on;
        testCorr(data_diff(:, i_var), data_diff(:, end));

    end

end
