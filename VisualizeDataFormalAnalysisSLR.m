classdef VisualizeDataFormalAnalysisSLR < VisualizeData

    methods

        function obj = VisualizeDataFormalAnalysisSLR()
            obj@VisualizeData();
            obj.papermode();

            obj.para_col.col1 = [79 118 101; 147 220 188; 1 118 99]' / 255; %FMA
            obj.para_col.col2 = [185	85	255; 238	137	255; 119	89	255]' / 255; %peak
            obj.para_col.col3 = [57	41	236; 22	139	236; 42	24	188]' / 255; %1/f
            obj.para_col.col4 = [255	67	162; 244	131	179; 152	39	97]' / 255; %fBOSC
            obj.para_col.col5 = [255	67	162; 244	131	179; 152	39	97]' / 255; %DAR
        end

    end

end
