function [] = Plot_results()
close all;
clear all;
clc;

plot()

%% Convergence_Graph
Nodes = [50, 100, 150, 200, 250];
load fitness;
for n = 1 : 5
    for j = 1 : size(Fit{1, 1},1) % For all algorithms
        val(j,:) = stats(Fit{1, n}(j,:));
    end
    disp('Statistical Analysis :')
    fprintf('Number of Task : %d\n ', Nodes(n));
    ln = {'BEST','WORST','MEAN','MEDIAN','STANDARD DEVIATION'};
    T = table(val(1, :)', val(2, :)', val(3, :)',val(4, :)', val(5, :)','Rownames',ln);
    T.Properties.VariableNames = {'AOA','AOO','OOA','AZOA','PROPOSED'};
    disp(T)
    
    figure,
    plot(Fit{1, n}(1,:),'r', 'LineWidth', 2)
    hold on;
    plot(Fit{1, n}(2,:),'g', 'LineWidth', 2)
    plot(Fit{1, n}(3,:),'b', 'LineWidth', 2)
    plot(Fit{1, n}(4,:),'m', 'LineWidth', 2)
    plot(Fit{1, n}(5,:),'k', 'LineWidth', 2)
    set(gca,'fontsize',20);
    xlabel('No. of Iterations','fontsize',16);
%     xticks([10 20 30  40 50])
    xlim([0 50])
    ylabel('Cost Function','fontsize',16);
    h = legend('AOA','AOO','OOA','AZOA','URV-AZOA');
    set(h,'fontsize',12,'Location','Best')
    print('-dtiff','-r300',['.\Results\', 'No of Nodes - ',num2str(Nodes(n))])
end
load RES;



%% Average Resource utlization
    X =(5:5:25);
    figure('Units', 'inches', 'Position', [1, 1, 4, 3]);
    b = bar(X, RES.ARU');
    b(1).FaceColor = [0 1 0];
    b(2).FaceColor = [1 0 1];
    b(3).FaceColor = [0.6350 0.0780 0.1840];
    b(4).FaceColor = [0.3010 0.7450 0.9330];
    b(5).FaceColor = [0 0 0];
    set(gca, 'FontSize', 14);
    set(gca, 'FontSize', 14);
    xlabel('No of Tasks', 'FontSize', 14);
    ylabel('Average Resource Utlization', 'FontSize', 14);
    h = legend('AOA','AOO','OOA','AZOA','URV-AZOA');
    set(h, 'fontsize', 10, 'Location', 'NorthEastOutside')
    print('-dtiff', '-r200', ['.\Results\', 'No of Tasks vs Average Resource utlization'])
    

%% Success Rate
    X =(5:5:25);
    figure('Units', 'inches', 'Position', [1, 1, 4, 3]);
    b = bar(X, RES.SuccRate');
    b(1).FaceColor = [0 1 0];
    b(2).FaceColor = [1 0 1];
    b(3).FaceColor = [0.6350 0.0780 0.1840];
    b(4).FaceColor = [0.3010 0.7450 0.9330];
    b(5).FaceColor = [0 0 0];
    set(gca, 'FontSize', 14);
    set(gca, 'FontSize', 14);
    xlabel('No of Tasks', 'FontSize', 14);
    ylabel('Success Rate', 'FontSize', 14);
    h = legend('AOA','AOO','OOA','AZOA','URV-AZOA');
    set(h, 'fontsize', 10, 'Location', 'NorthEastOutside')
    print('-dtiff', '-r200', ['.\Results\', 'No of Tasks vs Success Rate'])
    
    %% Delay
    X =(5:5:25);
    figure('Units', 'inches', 'Position', [1, 1, 4, 3]);
    b = bar(X, RES.Delay');
    b(1).FaceColor = [0 1 0];
    b(2).FaceColor = [1 0 1];
    b(3).FaceColor = [0.6350 0.0780 0.1840];
    b(4).FaceColor = [0.3010 0.7450 0.9330];
    b(5).FaceColor = [0 0 0];
    set(gca, 'FontSize', 14);
    set(gca, 'FontSize', 14);
    xlabel('No of Tasks', 'FontSize', 14);
    ylabel('Delay (S)', 'FontSize', 14);
    h = legend('AOA','AOO','OOA','AZOA','URV-AZOA');
    set(h, 'fontsize', 10, 'Location', 'NorthEastOutside')
    print('-dtiff', '-r200', ['.\Results\', 'No of Tasks vs Delay'])
    
    
    %% Throughput
    X =(5:5:25);
    figure('Units', 'inches', 'Position', [1, 1, 4, 3]);
    b = bar(X, RES.Thro');
    b(1).FaceColor = [0 1 0];
    b(2).FaceColor = [1 0 1];
    b(3).FaceColor = [0.6350 0.0780 0.1840];
    b(4).FaceColor = [0.3010 0.7450 0.9330];
    b(5).FaceColor = [0 0 0];
    set(gca, 'FontSize', 14);
    set(gca, 'FontSize', 14);
    xlabel('No of Tasks', 'FontSize', 14);
    ylabel('Throughput', 'FontSize', 14);
    h = legend('AOA','AOO','OOA','AZOA','URV-AZOA');
    set(h, 'fontsize', 10, 'Location', 'NorthEastOutside')
    print('-dtiff', '-r200', ['.\Results\', 'No of Tasks vs Throughput'])
    
   %% Execution time
    X =(5:5:25);
    figure('Units', 'inches', 'Position', [1, 1, 4, 3]);
    b = bar(X, RES.ExTime');
    b(1).FaceColor = [0 1 0];
    b(2).FaceColor = [1 0 1];
    b(3).FaceColor = [0.6350 0.0780 0.1840];
    b(4).FaceColor = [0.3010 0.7450 0.9330];
    b(5).FaceColor = [0 0 0];
    set(gca, 'FontSize', 14);
    set(gca, 'FontSize', 14);
    xlabel('No of Tasks', 'FontSize', 14);
    ylabel('Execution Time (S)', 'FontSize', 14);
    h = legend('AOA','AOO','OOA','AZOA','URV-AZOA');
    set(h, 'fontsize', 10, 'Location', 'NorthEastOutside')
    print('-dtiff', '-r200', ['.\Results\', 'No of Tasks vs Execution time'])
    
     %% Makespan
    X =(5:5:25);
    figure('Units', 'inches', 'Position', [1, 1, 4, 3]);
    b = bar(X, RES.Makespan');
    b(1).FaceColor = [0 1 0];
    b(2).FaceColor = [1 0 1];
    b(3).FaceColor = [0.6350 0.0780 0.1840];
    b(4).FaceColor = [0.3010 0.7450 0.9330];
    b(5).FaceColor = [0 0 0];
    set(gca, 'FontSize', 14);
    set(gca, 'FontSize', 14);
    xlabel('No of Tasks', 'FontSize', 14);
    ylabel('Makespan', 'FontSize', 14);
    h = legend('AOA','AOO','OOA','AZOA','URV-AZOA');
    set(h, 'fontsize', 10, 'Location', 'NorthEastOutside')
    print('-dtiff', '-r200', ['.\Results\', 'No of Tasks vs Makespan'])
    
    %% Scalability
    X = (5:5:25);
    figure('Units', 'inches', 'Position', [1, 1, 4, 3]);
    b = bar(X, RES.link_scala');
    b(1).FaceColor = [0 1 0];
    b(2).FaceColor = [1 0 1];
    b(3).FaceColor = [0.6350 0.0780 0.1840];
    b(4).FaceColor = [0.3010 0.7450 0.9330];
    b(5).FaceColor = [0 0 0];
    set(gca, 'FontSize', 14);
    set(gca, 'FontSize', 14);
    xlabel('No of Tasks', 'FontSize', 14);
    ylabel('Scalability', 'FontSize', 14);
    h = legend('AOA','AOO','OOA','AZOA','URV-AZOA');
    set(h, 'fontsize', 10, 'Location', 'NorthEastOutside')
    print('-dtiff', '-r200', ['.\Results\', 'No of Tasks vs Scalability'])
    
    %% Active Server Counts
    X = (5:5:25);
    figure('Units', 'inches', 'Position', [1, 1, 4, 3]);
    b = bar(X, RES.ActSer');
    b(1).FaceColor = [0 1 0];
    b(2).FaceColor = [1 0 1];
    b(3).FaceColor = [0.6350 0.0780 0.1840];
    b(4).FaceColor = [0.3010 0.7450 0.9330];
    b(5).FaceColor = [0 0 0];
    set(gca, 'FontSize', 14);
    set(gca, 'FontSize', 14);
    xlabel('No of Tasks', 'FontSize', 14);
    ylabel('Active Server Count', 'FontSize', 14);
    h = legend('AOA','AOO','OOA','AZOA','URV-AZOA');
    set(h, 'fontsize', 10, 'Location', 'NorthEastOutside')
    print('-dtiff', '-r200', ['.\Results\', 'No of Tasks vs Active Server Counts'])
    
    %% Total cost
    X = (5:5:25);
    figure('Units', 'inches', 'Position', [1, 1, 4, 3]);
    b = bar(X, RES.Total_cost');
    b(1).FaceColor = [0 1 0];
    b(2).FaceColor = [1 0 1];
    b(3).FaceColor = [0.6350 0.0780 0.1840];
    b(4).FaceColor = [0.3010 0.7450 0.9330];
    b(5).FaceColor = [0 0 0];
    set(gca, 'FontSize', 14);
    set(gca, 'FontSize', 14);
    xlabel('No of Tasks', 'FontSize', 14);
    ylabel('Total cost', 'FontSize', 14);
    h = legend('AOA','AOO','OOA','AZOA','URV-AZOA');
    set(h, 'fontsize', 10, 'Location', 'NorthEastOutside')
    print('-dtiff', '-r200', ['.\Results\', 'No of Tasks vs Total cost'])
    
    %%  Energy Consumption 
    X =(5:5:25);
    figure('Units', 'inches', 'Position', [1, 1, 4, 3]);
    b = bar(X, RES.Energy_Consumption');
    b(1).FaceColor = [0 1 0];
    b(2).FaceColor = [1 0 1];
    b(3).FaceColor = [0.6350 0.0780 0.1840];
    b(4).FaceColor = [0.3010 0.7450 0.9330];
    b(5).FaceColor = [0 0 0];
    set(gca, 'FontSize', 14);
    set(gca, 'FontSize', 14);
    xlabel('No of Tasks', 'FontSize', 14);
    ylabel('Energy Consumption (J)', 'FontSize', 14);
    h = legend('AOA','AOO','OOA','AZOA','URV-AZOA');
    set(h, 'fontsize', 10, 'Location', 'NorthEastOutside')
    print('-dtiff', '-r200', ['.\Results\', 'No of Tasks vs  Energy Consumption '])
    
    
    %%  Residual Energy 
    X =(5:5:25);
    figure('Units', 'inches', 'Position', [1, 1, 4, 3]);
    b = bar(X, RES.Residual_Energy');
    b(1).FaceColor = [0 1 0];
    b(2).FaceColor = [1 0 1];
    b(3).FaceColor = [0.6350 0.0780 0.1840];
    b(4).FaceColor = [0.3010 0.7450 0.9330];
    b(5).FaceColor = [0 0 0];
    set(gca, 'FontSize', 14);
    set(gca, 'FontSize', 14);
    xlabel('No of Tasks', 'FontSize', 14);
    ylabel('Residual Energy (J)', 'FontSize', 14);
    h = legend('AOA','AOO','OOA','AZOA','URV-AZOA');
    set(h, 'fontsize', 10, 'Location', 'NorthEastOutside')
    print('-dtiff', '-r200', ['.\Results\', 'No of Tasks vs  Residual Energy'])
    
    %% Total Completion time 
    X =(5:5:25);
    figure('Units', 'inches', 'Position', [1, 1, 4, 3]);
    b = bar(X, RES.TCT');
    b(1).FaceColor = [0 1 0];
    b(2).FaceColor = [1 0 1];
    b(3).FaceColor = [0.6350 0.0780 0.1840];
    b(4).FaceColor = [0.3010 0.7450 0.9330];
    b(5).FaceColor = [0 0 0];
    set(gca, 'FontSize', 14);
    set(gca, 'FontSize', 14);
    xlabel('No of Tasks', 'FontSize', 14);
    ylabel('Total Completion Time (S)', 'FontSize', 14);
    h = legend('AOA','AOO','OOA','AZOA','URV-AZOA');
    set(h, 'fontsize', 10, 'Location', 'NorthEastOutside')
    print('-dtiff', '-r200', ['.\Results\', 'No of Tasks vs  Total Completion time '])
    
    %% Average Waiting time 
    X =(5:5:25);
    figure('Units', 'inches', 'Position', [1, 1, 4, 3]);
    b = bar(X, RES.AWT');
    b(1).FaceColor = [0 1 0];
    b(2).FaceColor = [1 0 1];
    b(3).FaceColor = [0.6350 0.0780 0.1840];
    b(4).FaceColor = [0.3010 0.7450 0.9330];
    b(5).FaceColor = [0 0 0];
    set(gca, 'FontSize', 14);
    set(gca, 'FontSize', 14);
    xlabel('No of Tasks', 'FontSize', 14);
    ylabel('Average Waiting Time (S)', 'FontSize', 14);
    h = legend('AOA','AOO','OOA','AZOA','URV-AZOA');
    set(h, 'fontsize', 10, 'Location', 'NorthEastOutside')
    print('-dtiff', '-r200', ['.\Results\', 'No of Tasks vs  Average Waiting time '])
end


function[a] = stats(val)
a(1) = min(val);
a(2) = max(val);
a(3) = mean(val);
a(4) = median(val);
a(5) = std(val);
end