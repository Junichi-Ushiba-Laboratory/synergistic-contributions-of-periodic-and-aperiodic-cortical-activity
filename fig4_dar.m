result_ctra = load('./result_all_ctra.mat');
result_ctra = result_ctra.result_all;

result_ipsi = load('./result_all_ipsi.mat');
result_ipsi = result_ipsi.result_all_ipsi;
%%
dar_ipsi = os.cellfun(@(x)x.DAR, result_ipsi, 1);
dar_ctra = os.cellfun(@(x)x.DAR, result_ctra, 1);
idx_rj_formal = get_idx_rj_formal();
dar_ipsi(idx_rj_formal, :) = [];
dar_ctra(idx_rj_formal, :) = [];

fig1_demographics_fma;
FMA_pre = local.demographics.(name_fma_pre{end});
%%
UtilStat.corr(dar_ipsi(:, 1), FMA_pre, 1)
UtilStat.corr(dar_ctra(:, 1), FMA_pre, 0);
FMA_gain = [local.demographics.(name_fma_pre{end}), local.demographics.(name_fma_post{end})];
FMA_gain = FMA_gain(:, 2) - FMA_gain(:, 1);
res_corr = UtilStat.corr(dar_ipsi(:, 1), FMA_gain, 1);
