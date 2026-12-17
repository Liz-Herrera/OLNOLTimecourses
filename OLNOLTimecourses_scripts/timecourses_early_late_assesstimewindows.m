%plot key
% 'bilat_RSComplex.nii';
% 'bilat_ba2930.nii';
% 'bilat_hippo.nii';
% 'rbilat_NAcc.nii';
% 'rbilat_caudate.nii';
% 'rbilat_putamen.nii'

cd('C:\Users\giova\GaTech Dropbox\CoS\Psychology\MAP_Lab\Studies_ONGOING\COSPAL_Timecourses_EH\grp_indiv_timecourses')

sub_id = {'s01','s02','s03','s05','s07','s09','s10','s11','s12','s13','s14','s15','s17','s18','s19','s20','s21','s22','s23','s24'};

for s = 1:length(sub_id)
    
    load([sub_id{s} '_early_late_TC'])

for i = 1:length(subjects_tc.clusters)
    
   %early-late means per individual/subject (not group means)
   %to know which # [cell] is e.g. ol_new_early and which # is ol_new_late you need to look at the model file  
   %-for early_late - the names order specifies which order the conditions are modeled in
   %in other words, it tells us the order number of ol, nol...etc
 
   indiv_mean_new_ol_early{s}{i} = (subjects_tc.clusters{1,i}(:,3));
   indiv_mean_new_ol_late{s}{i} = (subjects_tc.clusters{1,i}(:,4));
   
   indiv_mean_new_nol_early{s}{i} = (subjects_tc.clusters{1,i}(:,1)); 
   indiv_mean_new_nol_late{s}{i} = (subjects_tc.clusters{1,i}(:,2));
     
end
end

%% new_nol early
%GROUP MEAN (opposed to individual mean)
nolearly_roi1 = [];
nolearly_roi2 = [];
nolearly_roi3 = [];
nolearly_roi4 = [];
nolearly_roi5 = [];
nolearly_roi6 = [];

for sub = 1:length(indiv_mean_new_nol_early)
    nolearly_roi1 = [nolearly_roi1 indiv_mean_new_nol_early{sub}{1}];
    nolearly_roi2 = [nolearly_roi2 indiv_mean_new_nol_early{sub}{2}];
    nolearly_roi3 = [nolearly_roi3 indiv_mean_new_nol_early{sub}{3}];
    nolearly_roi4 = [nolearly_roi4 indiv_mean_new_nol_early{sub}{4}];
    nolearly_roi5 = [nolearly_roi5 indiv_mean_new_nol_early{sub}{5}];
    nolearly_roi6 = [nolearly_roi6 indiv_mean_new_nol_early{sub}{6}];
                 
end

%% new_nol_late
% GROUP MEAN (opposed to individual mean)
nollate_roi1 = [];
nollate_roi2 = [];
nollate_roi3 = [];
nollate_roi4 = [];
nollate_roi5 = [];
nollate_roi6 = [];

for sub = 1:length(indiv_mean_new_nol_late)
    nollate_roi1 = [nollate_roi1 indiv_mean_new_nol_late{sub}{1}];
    nollate_roi2 = [nollate_roi2 indiv_mean_new_nol_late{sub}{2}];
    nollate_roi3 = [nollate_roi3 indiv_mean_new_nol_late{sub}{3}];
    nollate_roi4 = [nollate_roi4 indiv_mean_new_nol_late{sub}{4}];
    nollate_roi5 = [nollate_roi5 indiv_mean_new_nol_late{sub}{5}];
    nollate_roi6 = [nollate_roi6 indiv_mean_new_nol_late{sub}{6}];
                 
end

%% new ol early
olearly_roi1 = [];
olearly_roi2 = [];
olearly_roi3 = [];
olearly_roi4 = [];
olearly_roi5 = [];
olearly_roi6 = [];

for sub = 1:length(indiv_mean_new_ol_early)
    olearly_roi1 = [olearly_roi1 indiv_mean_new_ol_early{sub}{1}];
    olearly_roi2 = [olearly_roi2 indiv_mean_new_ol_early{sub}{2}];
    olearly_roi3 = [olearly_roi3 indiv_mean_new_ol_early{sub}{3}];
    olearly_roi4 = [olearly_roi4 indiv_mean_new_ol_early{sub}{4}];
    olearly_roi5 = [olearly_roi5 indiv_mean_new_ol_early{sub}{5}];
    olearly_roi6 = [olearly_roi6 indiv_mean_new_ol_early{sub}{6}];
                 
end


%% new ol late

ollate_roi1 = [];
ollate_roi2 = [];
ollate_roi3 = [];
ollate_roi4 = [];
ollate_roi5 = [];
ollate_roi6 = [];

for sub = 1:length(indiv_mean_new_ol_late)
    ollate_roi1 = [ollate_roi1 indiv_mean_new_ol_late{sub}{1}];
    ollate_roi2 = [ollate_roi2 indiv_mean_new_ol_late{sub}{2}];
    ollate_roi3 = [ollate_roi3 indiv_mean_new_ol_late{sub}{3}];
    ollate_roi4 = [ollate_roi4 indiv_mean_new_ol_late{sub}{4}];
    ollate_roi5 = [ollate_roi5 indiv_mean_new_ol_late{sub}{5}];
    ollate_roi6 = [ollate_roi6 indiv_mean_new_ol_late{sub}{6}];
                 
end

%% calculate timecourse differences from early to late! (late values minus early values for each timepoint)

nol_earlylate_diff_roi1 = nollate_roi1-nolearly_roi1;
nol_earlylate_diff_roi2 = nollate_roi2-nolearly_roi2;
nol_earlylate_diff_roi3 = nollate_roi3-nolearly_roi3;
nol_earlylate_diff_roi4 = nollate_roi4-nolearly_roi4;
nol_earlylate_diff_roi5 = nollate_roi5-nolearly_roi5;
nol_earlylate_diff_roi6 = nollate_roi6-nolearly_roi6;

ol_earlylate_diff_roi1 = ollate_roi1-olearly_roi1;
ol_earlylate_diff_roi2 = ollate_roi2-olearly_roi2;
ol_earlylate_diff_roi3 = ollate_roi3-olearly_roi3;
ol_earlylate_diff_roi4 = ollate_roi4-olearly_roi4;
ol_earlylate_diff_roi5 = ollate_roi5-olearly_roi5;
ol_earlylate_diff_roi6 = ollate_roi6-olearly_roi6;


%% calculate averages of the timecourse differences from early to late
res.grp_mean_roi1_new_nol_diff = mean(nol_earlylate_diff_roi1'); % note the ' "transposes" the roi1 matrix - this changes whether we averaged within column vs rows
res.grp_stderr_roi1_new_nol_diff = std(nol_earlylate_diff_roi1')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi2_new_nol_diff = mean(nol_earlylate_diff_roi2'); 
res.grp_stderr_roi2_new_nol_diff = std(nol_earlylate_diff_roi2')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi3_new_nol_diff = mean(nol_earlylate_diff_roi3'); 
res.grp_stderr_roi3_new_nol_diff = std(nol_earlylate_diff_roi3')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi4_new_nol_diff = mean(nol_earlylate_diff_roi4'); 
res.grp_stderr_roi4_new_nol_diff = std(nol_earlylate_diff_roi4')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi5_new_nol_diff = mean(nol_earlylate_diff_roi5'); 
res.grp_stderr_roi5_new_nol_diff = std(nol_earlylate_diff_roi5')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi6_new_nol_diff = mean(nol_earlylate_diff_roi6'); 
res.grp_stderr_roi6_new_nol_diff = std(nol_earlylate_diff_roi6')/sqrt(length(indiv_mean_new_nol_late));


res.grp_mean_roi1_new_ol_diff = mean(ol_earlylate_diff_roi1'); % note the ' "transposes" the roi1 matrix - this changes whether we averaged within column vs rows
res.grp_stderr_roi1_new_ol_diff = std(ol_earlylate_diff_roi1')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi2_new_ol_diff = mean(ol_earlylate_diff_roi2'); 
res.grp_stderr_roi2_new_ol_diff = std(ol_earlylate_diff_roi2')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi3_new_ol_diff = mean(ol_earlylate_diff_roi3'); 
res.grp_stderr_roi3_new_ol_diff = std(ol_earlylate_diff_roi3')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi4_new_ol_diff = mean(ol_earlylate_diff_roi4'); 
res.grp_stderr_roi4_new_ol_diff = std(ol_earlylate_diff_roi4')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi5_new_ol_diff = mean(ol_earlylate_diff_roi5'); 
res.grp_stderr_roi5_new_ol_diff = std(ol_earlylate_diff_roi5')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi6_new_ol_diff = mean(ol_earlylate_diff_roi6'); 
res.grp_stderr_roi6_new_ol_diff = std(ol_earlylate_diff_roi6')/sqrt(length(indiv_mean_new_nol_late));

%% plot grp mean timecourses early-late

% new_ol_early 'Color',[116,196,118])light green
% new_ol_late 'Color',[44,127,184]) dark blue-ish
% new_nol_early 'Color',[254,204,92]) light orange
% new_nol_late 'Color',[189,0,38]) dark red
%errorbar(res.grp_mean_roi2_new_nol,res.grp_stderr_roi2_new_nol,'Color',[0.4660 0.6740 0.1880],'LineWidth', 2)

%%%%%%%%%%%%%%%%%%%%
%% ALL TCS

    %color code
    %[0.498 0 1] violet
    %[0.5 0 0.5]  purple
    %[0.471 0.318 0.663] dark purple
    %'Color',[0.8 0.3333 0] burnt orange
    
 %% OL
    
 %Difference from early to late - NEW OL RSC vs RSComplex vs Hippocampus  (SfN)

figure
 hold on
   
   %plot with error bars
   errorbar(res.grp_mean_roi3_new_ol_diff,res.grp_stderr_roi3_new_ol_diff,'Color',[0.8500, 0.3250, 0.0980], 'LineWidth', 2) %burnt orange 
   errorbar(res.grp_mean_roi2_new_ol_diff,res.grp_stderr_roi2_new_ol_diff,'Color',[0.75, 0 0.75], 'LineWidth', 2) %violet
   errorbar(res.grp_mean_roi1_new_ol_diff,res.grp_stderr_roi1_new_ol_diff,'Color',[0, 0.4470, 0.7410], 'LineWidth', 2) %Klein blue 
    
   xticks([0:1:15]) %tickmarks for the TRs
   legend('Hippocampus','RSC','RSComplex','Location','eastoutside')
   title('Late-Early, New OL RSC vs RSComplex vs HC')
   hold off
   
 %%%%%%%%%%%%%%%%%%%%
 %% NOL
    
 %Difference from early to late - NEW NOL RSC vs RSComplex vs Hippocampus  (SfN)

figure
 hold on
   
   %plot with error bars
   errorbar(res.grp_mean_roi3_new_nol_diff,res.grp_stderr_roi3_new_nol_diff,'Color',[0.8500, 0.3250, 0.0980], 'LineWidth', 2) %burnt orange 
   errorbar(res.grp_mean_roi2_new_nol_diff,res.grp_stderr_roi2_new_nol_diff,'Color',[0.75, 0 0.75], 'LineWidth', 2) %violet
   errorbar(res.grp_mean_roi1_new_nol_diff,res.grp_stderr_roi1_new_nol_diff,'Color',[0, 0.4470, 0.7410], 'LineWidth', 2) %Klein blue 
    
   xticks([0:1:15]) %tickmarks for the TRs
   legend('Hippocampus','RSC','RSComplex','Location','eastoutside')
   title('Late-Early, New NOL RSC vs RSComplex vs HC')
   hold off
   
 

%% timecourse learning correlations
% this is a bit like functional connectivity: how does the CHANGE in
% timecourse from early to late in one ROI predict the change in the
% timecourse from early to late in another ROI?

%for example, does a drop in activity from early to late in the beginning
%of the maze predict increase activity in RSC? When?


OL_hippopredicingRSC = corr(ol_earlylate_diff_roi2',ol_earlylate_diff_roi3');%corr(ol_earlylate_diff_roi3',ol_earlylate_diff_roi2');
OL_hippopredicingRSC_early = corr(olearly_roi2',olearly_roi3');%corr(olearly_roi3',olearly_roi2');
OL_hippopredicingRSC_late = corr(ollate_roi2',ollate_roi3');%corr(ollate_roi3',ollate_roi2');
OL_hippopredicingRSComplex = corr(ol_earlylate_diff_roi1',ol_earlylate_diff_roi3');%corr(ol_earlylate_diff_roi3',ol_earlylate_diff_roi1');
OL_hippopredicingRSComplex_early = corr(olearly_roi1',olearly_roi3');%corr(olearly_roi3',olearly_roi1');
OL_hippopredicingRSComplex_late = corr(ollate_roi1',ollate_roi3');%corr(ollate_roi3',ollate_roi1');

OL_RSCpredicingRSComplex_early = corr(olearly_roi1',olearly_roi2');%corr(olearly_roi2',olearly_roi1');
OL_RSCpredicingRSComplex_late = corr(ollate_roi1',ollate_roi2');%corr(ollate_roi2',ollate_roi1');

%NOL_hippopredicingRSC = corr(nol_earlylate_diff_roi3',nol_earlylate_diff_roi2');
%NOL_hippopredicingRSComplex = corr(nol_earlylate_diff_roi3',nol_earlylate_diff_roi1');

NOL_hippopredicingRSC = corr(nol_earlylate_diff_roi2',nol_earlylate_diff_roi3');%corr(nol_earlylate_diff_roi3',nol_earlylate_diff_roi2');
NOL_hippopredicingRSC_early = corr(nolearly_roi2',nolearly_roi3');%corr(nolearly_roi3',nolearly_roi2');
NOL_hippopredicingRSC_late = corr(nollate_roi2',nollate_roi3');%corr(nollate_roi3',nollate_roi2');
NOL_hippopredicingRSComplex = corr(nol_earlylate_diff_roi1',nol_earlylate_diff_roi3');%corr(nol_earlylate_diff_roi3',nol_earlylate_diff_roi1');
NOL_hippopredicingRSComplex_early = corr(nolearly_roi1',nolearly_roi3');%corr(nolearly_roi3',nolearly_roi1');
NOL_hippopredicingRSComplex_late = corr(nollate_roi1',nollate_roi3');%corr(nollate_roi3',nollate_roi1');

NOL_RSCpredicingRSComplex_early = corr(nolearly_roi1',nolearly_roi2');%corr(nolearly_roi2',nolearly_roi1');
NOL_RSCpredicingRSComplex_late = corr(nollate_roi1',nollate_roi2');%corr(nollate_roi2',nollate_roi1');



   
%% ========================================================================
%  PLOT CORRELATION MATRICES (x-axis = HC TRs, y-axis = RSC/RSComplex TRs)
% =========================================================================
plot_list = {
    OL_hippopredicingRSC_early,       'New OL HC (x) vs RSC (y) - Early',       'Hippocampus TR', 'RSC TR';
    OL_hippopredicingRSC_late,        'New OL HC (x) vs RSC (y) - Late',        'Hippocampus TR', 'RSC TR';
    OL_hippopredicingRSComplex_early, 'New OL HC (x) vs RSComplex (y) - Early', 'Hippocampus TR', 'RSComplex TR';
    OL_hippopredicingRSComplex_late,  'New OL HC (x) vs RSComplex (y) - Late',  'Hippocampus TR', 'RSComplex TR';
    OL_RSCpredicingRSComplex_early,   'New OL RSC (x) vs RSComplex (y) - Early','RSC TR',         'RSComplex TR';
    OL_RSCpredicingRSComplex_late,    'New OL RSC (x) vs RSComplex (y) - Late', 'RSC TR',         'RSComplex TR'
};

for f = 1:size(plot_list, 1)
    figure;
    imagesc(plot_list{f, 1}, [-0.8 0.8]); % fixed color scale for Early vs Late comparison
    axis xy; axis square; colorbar;
    xlabel(plot_list{f, 3});
    ylabel(plot_list{f, 4});
    title(plot_list{f, 2});
    
    % Optional: outline a priori windows on HC vs RSC/RSComplex plots
    if f <= 4
        hold on;
        % CX(mid: y=8:10) -> HC(goal: x=11:15) [middle-right]
        rectangle('Position', [10.5, 7.5, 5, 3], 'EdgeColor', 'w', 'LineWidth', 1.5, 'LineStyle', '--');
        % HC(mid: x=8:10) -> CX(goal: y=11:15) [top-middle]
        rectangle('Position', [7.5, 10.5, 3, 5], 'EdgeColor', 'k', 'LineWidth', 1.5, 'LineStyle', ':');
        hold off;
    end
end

%% ========================================================================
%  STATISTICAL TESTING FOR FIGURE 3A (EARLY vs. LATE & TEMPORAL ASYMMETRY)
%  Synced to plots: ROWS (y) = RSC/RSComplex, COLS (x) = HC (roi3)
% =========================================================================
rng(42);
nPerm = 10000;

cueTRs  = 3:6;
midTRs  = 8:10;   % 1st Hallway (8:9) + 2nd Hallway (9:10)
goalTRs = 11:15;

pairs = {
    'HC_vs_RSC',       olearly_roi3', ollate_roi3', olearly_roi2', ollate_roi2';
    'HC_vs_RSComplex', olearly_roi3', ollate_roi3', olearly_roi1', ollate_roi1'
};

stats_fig3A = struct();

for pIdx = 1:size(pairs, 1)
    pairName = pairs{pIdx, 1};
    HC_e = pairs{pIdx, 2}; % [nSubj x nTR]
    HC_l = pairs{pIdx, 3};
    CX_e = pairs{pIdx, 4}; % Cortical ROI (RSC or RSComplex)
    CX_l = pairs{pIdx, 5};
    
    [nSubj, nTR] = size(HC_e);
    
    % --- 1. Observed Fisher-z matrices (Rows = CX, Cols = HC) ---
    R_e = corr(CX_e, HC_e);
    R_l = corr(CX_l, HC_l);
    Z_e = atanh(max(min(R_e, 0.9999), -0.9999));
    Z_l = atanh(max(min(R_l, 0.9999), -0.9999));
    Z_diff_obs = Z_l - Z_e;
    
    % --- 2. Early vs. Late within-subject permutation distribution ---
    Z_diff_perm = zeros(nTR, nTR, nPerm);
    for k = 1:nPerm
        swap = rand(nSubj, 1) > 0.5;
        hc_e_p = HC_e; hc_l_p = HC_l;
        cx_e_p = CX_e; cx_l_p = CX_l;
        
        hc_e_p(swap, :) = HC_l(swap, :);  hc_l_p(swap, :) = HC_e(swap, :);
        cx_e_p(swap, :) = CX_l(swap, :);  cx_l_p(swap, :) = CX_e(swap, :);
        
        r_ep = corr(cx_e_p, hc_e_p);
        r_lp = corr(cx_l_p, hc_l_p);
        Z_diff_perm(:, :, k) = atanh(max(min(r_lp, 0.9999), -0.9999)) - ...
                               atanh(max(min(r_ep, 0.9999), -0.9999));
    end
    
    % --- 3. A priori window tests (Late - Early) ---
    % (a) Cortical Midroute (rows) -> HC Goal (cols)
    obs_mid2goal  = mean(Z_diff_obs(midTRs, goalTRs), 'all');
    perm_mid2goal = squeeze(mean(Z_diff_perm(midTRs, goalTRs, :), [1 2]));
    p_mid2goal    = (sum(abs(perm_mid2goal) >= abs(obs_mid2goal)) + 1) / (nPerm + 1);
    
    % (b) Midroute Synchronization: Cortical Midroute (rows) <-> HC Midroute (cols)
    obs_mid2mid  = mean(Z_diff_obs(midTRs, midTRs), 'all');
    perm_mid2mid = squeeze(mean(Z_diff_perm(midTRs, midTRs, :), [1 2]));
    p_mid2mid    = (sum(abs(perm_mid2mid) >= abs(obs_mid2mid)) + 1) / (nPerm + 1);
    
    % (c) Learning-related change in asymmetry: Asym_Late - Asym_Early
    obs_asym_shift  = mean(Z_diff_obs(midTRs, goalTRs), 'all') - ...
                      mean(Z_diff_obs(goalTRs, midTRs), 'all');
    perm_asym_shift = squeeze(mean(Z_diff_perm(midTRs, goalTRs, :), [1 2])) - ...
                      squeeze(mean(Z_diff_perm(goalTRs, midTRs, :), [1 2]));
    p_asym_shift    = (sum(abs(perm_asym_shift) >= abs(obs_asym_shift)) + 1) / (nPerm + 1);
    
    % --- 4. Temporal Asymmetry within Early and Late separately ---
    HC_ez = zscore(HC_e, 0, 1);  CX_ez = zscore(CX_e, 0, 1);
    HC_lz = zscore(HC_l, 0, 1);  CX_lz = zscore(CX_l, 0, 1);
    
    obs_asym_early = mean(Z_e(midTRs, goalTRs), 'all') - mean(Z_e(goalTRs, midTRs), 'all');
    obs_asym_late  = mean(Z_l(midTRs, goalTRs), 'all') - mean(Z_l(goalTRs, midTRs), 'all');
    
    perm_asym_early = zeros(nPerm, 1);
    perm_asym_late  = zeros(nPerm, 1);
    for k = 1:nPerm
        swap_e = rand(nSubj, 1) > 0.5;
        Ae = CX_ez; Be = HC_ez;
        Ae(swap_e, :) = HC_ez(swap_e, :);
        Be(swap_e, :) = CX_ez(swap_e, :);
        zpe = atanh(max(min(corr(Ae, Be), 0.9999), -0.9999));
        perm_asym_early(k) = mean(zpe(midTRs, goalTRs), 'all') - mean(zpe(goalTRs, midTRs), 'all');
        
        swap_l = rand(nSubj, 1) > 0.5;
        Al = CX_lz; Bl = HC_lz;
        Al(swap_l, :) = HC_lz(swap_l, :);
        Bl(swap_l, :) = CX_lz(swap_l, :);
        zpl = atanh(max(min(corr(Al, Bl), 0.9999), -0.9999));
        perm_asym_late(k) = mean(zpl(midTRs, goalTRs), 'all') - mean(zpl(goalTRs, midTRs), 'all');
    end
    p_asym_early = (sum(abs(perm_asym_early) >= abs(obs_asym_early)) + 1) / (nPerm + 1);
    p_asym_late  = (sum(abs(perm_asym_late)  >= abs(obs_asym_late))  + 1) / (nPerm + 1);
    
    % Store & print summary
    stats_fig3A.(pairName) = struct( ...
        'r_early_CXmid_HCgoal', tanh(mean(Z_e(midTRs, goalTRs), 'all')), ...
        'r_early_HCmid_CXgoal', tanh(mean(Z_e(goalTRs, midTRs), 'all')), ...
        'r_late_CXmid_HCgoal',  tanh(mean(Z_l(midTRs, goalTRs), 'all')), ...
        'r_late_HCmid_CXgoal',  tanh(mean(Z_l(goalTRs, midTRs), 'all')), ...
        'dZ_mid2goal', obs_mid2goal, 'p_mid2goal', p_mid2goal, ...
        'r_early_mid2mid', tanh(mean(Z_e(midTRs, midTRs), 'all')), ...
        'r_late_mid2mid',  tanh(mean(Z_l(midTRs, midTRs), 'all')), ...
        'dZ_mid2mid', obs_mid2mid, 'p_mid2mid', p_mid2mid, ...
        'dZ_asym_early', obs_asym_early, 'p_asym_early', p_asym_early, ...
        'dZ_asym_late',  obs_asym_late,  'p_asym_late',  p_asym_late, ...
        'dZ_asym_shift', obs_asym_shift, 'p_asym_shift', p_asym_shift);
    
    fprintf('\n=== %s (Rows=CX, Cols=HC) ===\n', pairName);
    fprintf('Midroute->HC Goal shift: r_early=%.2f -> r_late=%.2f (dZ=%.2f, p=%.4f)\n', ...
            tanh(mean(Z_e(midTRs, goalTRs), 'all')), tanh(mean(Z_l(midTRs, goalTRs), 'all')), obs_mid2goal, p_mid2goal);
    fprintf('Midroute Sync shift:     r_early=%.2f -> r_late=%.2f (dZ=%.2f, p=%.4f)\n', ...
            tanh(mean(Z_e(midTRs, midTRs), 'all')), tanh(mean(Z_l(midTRs, midTRs), 'all')), obs_mid2mid, p_mid2mid);
    fprintf('Early Asymmetry:         CX(mid)->HC(goal) r=%.2f vs HC(mid)->CX(goal) r=%.2f (dZ=%.2f, p=%.4f)\n', ...
            tanh(mean(Z_e(midTRs, goalTRs), 'all')), tanh(mean(Z_e(goalTRs, midTRs), 'all')), obs_asym_early, p_asym_early);
    fprintf('Late Asymmetry:          CX(mid)->HC(goal) r=%.2f vs HC(mid)->CX(goal) r=%.2f (dZ=%.2f, p=%.4f)\n', ...
            tanh(mean(Z_l(midTRs, goalTRs), 'all')), tanh(mean(Z_l(goalTRs, midTRs), 'all')), obs_asym_late, p_asym_late);
    fprintf('Asymmetry Shift (L-E):   dZ=%.2f, p=%.4f\n', obs_asym_shift, p_asym_shift);
end

 save('group_timecourses_early-late','res')
 save('indiv_timecourses_early-late','indiv_mean_new_ol_early','indiv_mean_new_nol_early','indiv_mean_new_ol_late','indiv_mean_new_nol_late')
   
   a=[];


