classdef LocalStrokeLongitudinal < handle

    properties (Access = protected)
        path_demographics = './demographics_sub.csv';
    end

    properties (Access = public)
        demographics = [];
        name_demographics = [];
    end

    methods (Access = public)

        function obj = LocalStrokeLongitudinal();
            obj.demographics = readtable(obj.path_demographics, 'VariableNamingRule', 'preserve');
            obj.name_demographics = obj.demographics.Properties.VariableNames;
        end

    end

    methods (Static)

        function suffixes = get_suffixes(name_field)
            suffixes = cellfun(@(s) s(find(s == '_', 1, 'last') + 1:end), name_field, 'UniformOutput', false);
        end

        function middle = get_middle(name_field)
            idxs = cellfun(@(s) strfind(s, '_'), name_field, 'UniformOutput', false);
            middle = cellfun(@(s, idx) s(idx(end - 1) + 1:idx(end) - 1), name_field, idxs, 'UniformOutput', false);
        end

    end

end
