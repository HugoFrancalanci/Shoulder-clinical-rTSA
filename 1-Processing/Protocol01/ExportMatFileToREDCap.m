% Author     :   F. Moissenet
%                Kinesiology Laboratory (K-LAB)
%                University of Geneva
%                https://www.unige.ch/medecine/kinesiology
% License    :   Creative Commons Attribution-NonCommercial 4.0 International License 
%                https://creativecommons.org/licenses/by-nc/4.0/legalcode
% Source code:   To be defined
% Reference  :   To be defined
% Date       :   April 2022
% -------------------------------------------------------------------------
% Description:   MAIN routine to export MAT file data to REDCap
% -------------------------------------------------------------------------
% This work is licensed under the Creative Commons Attribution - 
% NonCommercial 4.0 International License. To view a copy of this license, 
% visit http://creativecommons.org/licenses/by-nc/4.0/ or send a letter to 
% Creative Commons, PO Box 1866, Mountain View, CA 94042, USA.
% -------------------------------------------------------------------------

clearvars;
close all;
warning off;
clc;

Folder2.toolbox       = 'C:\Users\Moissenet Florent\OneDrive - unige.ch\_CLINIQUE\Matlab\KLAB_ShoulderAnalysis_Toolbox\1-Processing\Protocol01\';
Folder2.data          = 'C:\Users\Moissenet Florent\OneDrive - unige.ch\_CLINIQUE\Données\KLAB-UPPERLIMB-PROTOCOL01\Data\';
Folder2.dependencies  = 'C:\Users\Moissenet Florent\OneDrive - unige.ch\_CLINIQUE\Matlab\KLAB_ShoulderAnalysis_Toolbox\1-Processing\dependencies\';
addpath(genpath(Folder2.dependencies));
cd(Folder2.data);

redcap_url   = 'https://qualite.hug.ch/redcap_v14.0.17/API/';
redcap_token = '5A963DAF4EBDBABA40107A4B0F2B6DF0';
response     = REDCap('init','url',redcap_url,'token',redcap_token);

%%

% PRE
run([Folder2.toolbox,'patientList_PRE_local.m']); % patientList, local file ignored by Git

for ipatient = 1:size(patientList,1)

    disp(num2str(ipatient));

    % Patient
    cd(Folder2.data);
    record   = patientList{ipatient,1};

    if ~strcmp(patientList{ipatient,2},'')

        cd(patientList{ipatient,2});
        matFile = dir('*.mat');
        load(matFile.name);
    
        if contains(Session.objective,'pré-') || contains(Session.objective,'pre-')
    
            event    = 'pre_operative_arm_1';
            instance = '0';
    
            % Metadata
            field    = 'klab_session_date';
            content  = datestr(Session.date,'yyyy-mm-dd');
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_session_operator';
            content  = 'Florent Moissenet (0)';
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_toolbox';
            content  = 'v2 (1)';
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_session_mass';
            content  = num2str(Session.patientBodyMass);
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_session_height';
            content  = num2str(Session.patientHeight);
            response = REDCap('write',record,event,field,content,instance);
            
            % Pain
            field    = 'klab_records_analytic1_state';
            content  = 'Yes (1)';
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_records_analytic1_pain';
            if strcmp(Pathology.Diagnosis.side,'Droite')
                if isfield(Session.Pain,'Rvalue')
                    content  = num2str(Session.Pain.Rvalue(4));
                else
                    content  = num2str(Session.Pain.value(4));
                end
            elseif strcmp(Pathology.Diagnosis.side,'Gauche')
                if isfield(Session.Pain,'Rvalue')
                    content  = num2str(Session.Pain.Lvalue(4));
                else
                    content  = num2str(Session.Pain.value(4));
                end
            end
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_records_analytic2_state';
            content  = 'Yes (1)';
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_records_analytic2_pain';
            if strcmp(Pathology.Diagnosis.side,'Droite')
                if isfield(Session.Pain,'Rvalue')
                    content  = num2str(Session.Pain.Rvalue(5));
                else
                    content  = num2str(Session.Pain.value(5));
                end
            elseif strcmp(Pathology.Diagnosis.side,'Gauche')
                if isfield(Session.Pain,'Rvalue')
                    content  = num2str(Session.Pain.Lvalue(5));
                else
                    content  = num2str(Session.Pain.value(5));
                end
            end
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_records_analytic3_state';
            content  = 'Yes (1)';
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_records_analytic3_pain';
            if strcmp(Pathology.Diagnosis.side,'Droite')
                if isfield(Session.Pain,'Rvalue')
                    content  = num2str(Session.Pain.Rvalue(6));
                else
                    content  = num2str(Session.Pain.value(6));
                end
            elseif strcmp(Pathology.Diagnosis.side,'Gauche')
                if isfield(Session.Pain,'Rvalue')
                    content  = num2str(Session.Pain.Lvalue(6));
                else
                    content  = num2str(Session.Pain.value(6));
                end
            end
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_records_analytic4_state';
            content  = 'Yes (1)';
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_records_analytic4_pain';
            if strcmp(Pathology.Diagnosis.side,'Droite')
                if isfield(Session.Pain,'Rvalue')
                    content  = num2str(Session.Pain.Rvalue(7));
                else
                    content  = num2str(Session.Pain.value(7));
                end
            elseif strcmp(Pathology.Diagnosis.side,'Gauche')
                if isfield(Session.Pain,'Rvalue')
                    content  = num2str(Session.Pain.Lvalue(7));
                else
                    content  = num2str(Session.Pain.value(7));
                end
            end
            response = REDCap('write',record,event,field,content,instance);
            
            % Max amplitude
            field    = 'klab_results_right_analytic1_max';
            for icycle = 1:size(Report.Analytic(1).Kinematics.Joint(1).Euler,3)
                angle(icycle) = max(abs(Report.Analytic(1).Kinematics.Joint(1).Euler(:,3,icycle)));
            end
            content = num2str(round(max(angle)));
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_results_left_analytic1_max';
            for icycle = 1:size(Report.Analytic(1).Kinematics.Joint(6).Euler,3)
                angle(icycle) = max(abs(Report.Analytic(1).Kinematics.Joint(6).Euler(:,3,icycle)));
            end
            content = num2str(round(max(angle)));
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_results_right_analytic2_max';
            for icycle = 1:size(Report.Analytic(2).Kinematics.Joint(1).Euler,3)
                angle(icycle) = max(abs(Report.Analytic(2).Kinematics.Joint(1).Euler(:,1,icycle)));
            end
            content = num2str(round(max(angle)));
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_results_left_analytic2_max';
            for icycle = 1:size(Report.Analytic(2).Kinematics.Joint(6).Euler,3)
                angle(icycle) = max(abs(Report.Analytic(2).Kinematics.Joint(6).Euler(:,1,icycle)));
            end
            content = num2str(round(max(angle)));
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_results_right_analytic3_max';
            for icycle = 1:size(Report.Analytic(3).Kinematics.Joint(1).Euler,3)
                angle(icycle) = max(-(Report.Analytic(3).Kinematics.Joint(1).Euler(:,2,icycle)));
            end
            content = num2str(round(max(angle)));
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_results_left_analytic3_max';
            for icycle = 1:size(Report.Analytic(3).Kinematics.Joint(6).Euler,3)
                angle(icycle) = max(-(Report.Analytic(3).Kinematics.Joint(6).Euler(:,2,icycle)));
            end
            content = num2str(round(max(angle)));
            response = REDCap('write',record,event,field,content,instance);
            if size(Report.Analytic,2) > 3
                field    = 'klab_results_right_analytic4_max';
                for icycle = 1:size(Report.Analytic(4).Kinematics.Joint(1).Euler,3)
                    angle(icycle) = max((Report.Analytic(4).Kinematics.Joint(1).Euler(:,2,icycle)));
                end
                content = num2str(round(max(angle)));
                response = REDCap('write',record,event,field,content,instance);
                field    = 'klab_results_left_analytic4_max';
                for icycle = 1:size(Report.Analytic(4).Kinematics.Joint(6).Euler,3)
                    angle(icycle) = max((Report.Analytic(4).Kinematics.Joint(6).Euler(:,2,icycle)));
                end
                content = num2str(round(max(angle)));
                response = REDCap('write',record,event,field,content,instance);
            end
    
        end
    end
end
%%
% POST
clear patientList;
run([Folder2.toolbox,'patientList_POST_local.m']); % patientList, local file ignored by Git

for ipatient = 1:size(patientList,1)

    disp(num2str(ipatient));

    % Patient
    cd(Folder2.data);
    record   = patientList{ipatient,1};

    if ~strcmp(patientList{ipatient,2},'')

        cd(patientList{ipatient,2});
        matFile = dir('*.mat');
        load(matFile.name);
    
        if contains(Session.objective,'post-')
    
            event    = 'post_operative_arm_1';
            instance = '1';
    
            % Metadata
            field    = 'klab_session_date';
            content  = datestr(Session.date,'yyyy-mm-dd');
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_session_operator';
            content  = 'Florent Moissenet (0)';
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_toolbox';
            content  = 'v2 (1)';
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_session_mass';
            content  = num2str(Session.patientBodyMass);
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_session_height';
            content  = num2str(Session.patientHeight);
            response = REDCap('write',record,event,field,content,instance);
            
            % Pain
            field    = 'klab_records_analytic1_pain';
            if strcmp(Pathology.Diagnosis.side,'Droite')
                if isfield(Session.Pain,'Rvalue')
                    content  = num2str(Session.Pain.Rvalue(4));
                else
                    content  = num2str(Session.Pain.value(4));
                end
            elseif strcmp(Pathology.Diagnosis.side,'Gauche')
                if isfield(Session.Pain,'Rvalue')
                    content  = num2str(Session.Pain.Lvalue(4));
                else
                    content  = num2str(Session.Pain.value(4));
                end
            end
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_records_analytic2_pain';
            if strcmp(Pathology.Diagnosis.side,'Droite')
                if isfield(Session.Pain,'Rvalue')
                    content  = num2str(Session.Pain.Rvalue(5));
                else
                    content  = num2str(Session.Pain.value(5));
                end
            elseif strcmp(Pathology.Diagnosis.side,'Gauche')
                if isfield(Session.Pain,'Rvalue')
                    content  = num2str(Session.Pain.Lvalue(5));
                else
                    content  = num2str(Session.Pain.value(5));
                end
            end
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_records_analytic3_pain';
            if strcmp(Pathology.Diagnosis.side,'Droite')
                if isfield(Session.Pain,'Rvalue')
                    content  = num2str(Session.Pain.Rvalue(6));
                else
                    content  = num2str(Session.Pain.value(6));
                end
            elseif strcmp(Pathology.Diagnosis.side,'Gauche')
                if isfield(Session.Pain,'Rvalue')
                    content  = num2str(Session.Pain.Lvalue(6));
                else
                    content  = num2str(Session.Pain.value(6));
                end
            end
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_records_analytic4_pain';
            if strcmp(Pathology.Diagnosis.side,'Droite')
                if isfield(Session.Pain,'Rvalue')
                    content  = num2str(Session.Pain.Rvalue(7));
                else
                    content  = num2str(Session.Pain.value(7));
                end
            elseif strcmp(Pathology.Diagnosis.side,'Gauche')
                if isfield(Session.Pain,'Rvalue')
                    content  = num2str(Session.Pain.Lvalue(7));
                else
                    content  = num2str(Session.Pain.value(7));
                end
            end
            response = REDCap('write',record,event,field,content,instance);
            
            % Max amplitude
            field    = 'klab_results_right_analytic1_max';
            for icycle = 1:size(Report.Analytic(1).Kinematics.Joint(1).Euler,3)
                angle(icycle) = max(abs(Report.Analytic(1).Kinematics.Joint(1).Euler(:,3,icycle)));
            end
            content = num2str(round(max(angle)));
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_results_left_analytic1_max';
            for icycle = 1:size(Report.Analytic(1).Kinematics.Joint(6).Euler,3)
                angle(icycle) = max(abs(Report.Analytic(1).Kinematics.Joint(6).Euler(:,3,icycle)));
            end
            content = num2str(round(max(angle)));
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_results_right_analytic2_max';
            for icycle = 1:size(Report.Analytic(2).Kinematics.Joint(1).Euler,3)
                angle(icycle) = max(abs(Report.Analytic(2).Kinematics.Joint(1).Euler(:,1,icycle)));
            end
            content = num2str(round(max(angle)));
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_results_left_analytic2_max';
            for icycle = 1:size(Report.Analytic(2).Kinematics.Joint(6).Euler,3)
                angle(icycle) = max(abs(Report.Analytic(2).Kinematics.Joint(6).Euler(:,1,icycle)));
            end
            content = num2str(round(max(angle)));
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_results_right_analytic3_max';
            for icycle = 1:size(Report.Analytic(3).Kinematics.Joint(1).Euler,3)
                angle(icycle) = max(-(Report.Analytic(3).Kinematics.Joint(1).Euler(:,2,icycle)));
            end
            content = num2str(round(max(angle)));
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_results_left_analytic3_max';
            for icycle = 1:size(Report.Analytic(3).Kinematics.Joint(6).Euler,3)
                angle(icycle) = max(-(Report.Analytic(3).Kinematics.Joint(6).Euler(:,2,icycle)));
            end
            content = num2str(round(max(angle)));
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_results_right_analytic4_max';
            for icycle = 1:size(Report.Analytic(4).Kinematics.Joint(1).Euler,3)
                angle(icycle) = max((Report.Analytic(4).Kinematics.Joint(1).Euler(:,2,icycle)));
            end
            content = num2str(round(max(angle)));
            response = REDCap('write',record,event,field,content,instance);
            field    = 'klab_results_left_analytic4_max';
            for icycle = 1:size(Report.Analytic(4).Kinematics.Joint(6).Euler,3)
                angle(icycle) = max((Report.Analytic(4).Kinematics.Joint(6).Euler(:,2,icycle)));
            end
            content = num2str(round(max(angle)));
            response = REDCap('write',record,event,field,content,instance);
    
        end
    end
end