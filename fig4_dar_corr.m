local = LocalStrokeLongitudinal();
table_var = readtable('./SLR_raw.csv');
name_var = table_var.Properties.VariableNames';
data = table_var.Variables;

util_rmcorr = UtilRepeatedMeasuresCorrelation();

%% ipsi and ctra, periodic and aperiodic
dar_ipsi = find(contains(name_var, 'ipsi') & contains(name_var, 'DAR'));
dar_ipsi = reshape(data(:, dar_ipsi), [], 1);
dar_ctra = find(contains(name_var, 'ctra') & contains(name_var, 'DAR'));
dar_ctra = reshape(data(:, dar_ctra), [], 1);

idx_ip = find(contains(name_var, 'ipsi') & contains(name_var, 'Periodic'));
periodic_ipsi = reshape(data(:, idx_ip), [], 1);

idx_ia = find(contains(name_var, 'ipsi') & contains(name_var, 'Aperiodic'));
aperiodic_ipsi = reshape(data(:, idx_ia), [], 1);

idx_cp = find(contains(name_var, 'ctra') & contains(name_var, 'Periodic'));
periodic_ctra = reshape(data(:, idx_cp), [], 1);

idx_ca = find(contains(name_var, 'ctra') & contains(name_var, 'Aperiodic'));
aperiodic_ctra = reshape(data(:, idx_ca), [], 1);

idx_FMA = find(contains(name_var, 'FMA'));
FMA = reshape(data(:, idx_FMA), [], 1);

idx_sub = [[1:41], [1:41]]';

result_rmcorr_ipsi_periodic = util_rmcorr.main(periodic_ipsi, dar_ipsi, idx_sub);
result_rmcorr_ipsi_aperiodic = util_rmcorr.main(aperiodic_ipsi, dar_ipsi, idx_sub);
result_rmcorr_ctra_periodic = util_rmcorr.main(periodic_ctra, dar_ctra, idx_sub);
result_rmcorr_ctra_aperiodic = util_rmcorr.main(aperiodic_ctra, dar_ctra, idx_sub);

result_rmcorr_ipsi_fma = util_rmcorr.main(dar_ipsi, FMA, idx_sub);
result_rmcorr_ctra_fma = util_rmcorr.main(dar_ctra, FMA, idx_sub);
%%
result_rmcorr_dar = os.set_result(result_rmcorr_ipsi_periodic, result_rmcorr_ipsi_aperiodic, result_rmcorr_ctra_periodic, result_rmcorr_ctra_aperiodic);
%% scatter
if contains(mfilename, 'Live')
    close all
    vi = VisualizeDataFormalAnalysisSLR();
    name_field = fieldnames(result_rmcorr_dar);
    num_field = numel(name_field);

    suffixes = local.get_suffixes(name_field);
    middle = local.get_middle(name_field);

    for i_field = 1:num_field

        result_rmcorr_dar_ = result_rmcorr_dar.(name_field{i_field});
        data_var = table2array(result_rmcorr_dar_.data_input);

        num_sub = max(data_var(:, end));
        idx_pre = 1:num_sub;
        idx_post = num_sub + 1:num_sub * 2;

        vi.figure([1 1 89 100]);
        scatter(data_var(idx_pre, 1), data_var(idx_pre, 2), 12, vi.get_color(1, 1)', 'filled');
        hold on;
        scatter(data_var(idx_post, 1), data_var(idx_post, 2), 12, vi.get_color(1, 2)', 'filled');

        if result_rmcorr_dar_.pval < 0.05
            l = util_rmcorr.plot(result_rmcorr_dar_, vi);
            fcn_set = @(x)set(x, 'LineWidth', 0.5);
            arrayfun(fcn_set, l);
        end

        if contains(suffixes{i_field}, 'aperiodic')
            vi.set_label('Aperiodic exponent', 'DAR');
            xlim([0 2.5])
        else
            vi.set_label('Periodic peak', 'DAR');
            xlim([0 1])
        end

        vi.set_title(sprintf(''));
        vi.set_fig(4, 8);

    end

end
