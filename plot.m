function [] = plot()
clc;
clear all;
close all;

load Results;

%% Average Resource utlization
Without_counts = Results.ARU(4, :);  
With_counts = Results.ARU(5, :);  
data = [Without_counts; With_counts]';
figure;
b = bar(data, 'grouped'); 
b(1).FaceColor = [0.8980 0.4902 0.4667]; 
b(2).FaceColor = [0.3686 0.7804 0.8500];
set(gca, 'XTickLabel', {'5','10','15','20','25'});
xlabel('No of Tasks', 'FontSize', 14);
ylabel('Average Resource Utilization', 'FontSize', 14);
legend({'AZOA','URV-AZOA'}, 'Location', 'northoutside', 'Orientation', 'horizontal');
grid on;
box off;
set(gca, 'Color', [0.95 0.95 0.95]); 
set(gcf, 'Color', [1 1 1]); 
print('-dtiff', '-r300', ['.\Results\', 'Channel vs Average Resource utlization'])

%% Success Rate
Without_counts = Results.SuccRate(4, :);  
With_counts = Results.SuccRate(5, :);  
data = [Without_counts; With_counts]';
figure;
b = bar(data, 'grouped'); 
b(1).FaceColor = [0.8980 0.4902 0.4667]; 
b(2).FaceColor = [0.3686 0.7804 0.8500];
set(gca, 'XTickLabel', {'5','10','15','20','25'});
xlabel('No of Tasks', 'FontSize', 14);
ylabel('Success Rate', 'FontSize', 14);
legend({'AZOA','URV-AZOA'}, 'Location', 'northoutside', 'Orientation', 'horizontal');
grid on;
box off;
set(gca, 'Color', [0.95 0.95 0.95]); 
set(gcf, 'Color', [1 1 1]); 
print('-dtiff', '-r300', ['.\Results\', 'Channel vs Success Rate'])

%% Delay
Without_counts = Results.Delay(4, :);  
With_counts = Results.Delay(5, :);  
data = [Without_counts; With_counts]';
figure;
b = bar(data, 'grouped'); 
b(1).FaceColor = [0.8980 0.4902 0.4667]; 
b(2).FaceColor = [0.3686 0.7804 0.8500];
set(gca, 'XTickLabel', {'5','10','15','20','25'});
xlabel('No of Tasks', 'FontSize', 14);
ylabel('Delay (S)', 'FontSize', 14);
legend({'AZOA','URV-AZOA'}, 'Location', 'northoutside', 'Orientation', 'horizontal');
grid on;
box off;
set(gca, 'Color', [0.95 0.95 0.95]); 
set(gcf, 'Color', [1 1 1]); 
print('-dtiff', '-r300', ['.\Results\', 'Channel vs Delay'])

%% Throughput
Without_counts = Results.Thro(4, :);  
With_counts = Results.Thro(5, :);  
data = [Without_counts; With_counts]';
figure;
b = bar(data, 'grouped'); 
b(1).FaceColor = [0.8980 0.4902 0.4667]; 
b(2).FaceColor = [0.3686 0.7804 0.8500];
set(gca, 'XTickLabel', {'5','10','15','20','25'});
xlabel('No of Tasks', 'FontSize', 14);
ylabel('Throughput', 'FontSize', 14);
legend({'AZOA','URV-AZOA'}, 'Location', 'northoutside', 'Orientation', 'horizontal');
grid on;
box off;
set(gca, 'Color', [0.95 0.95 0.95]); 
set(gcf, 'Color', [1 1 1]); 
print('-dtiff', '-r300', ['.\Results\', 'Channel vs Throughput'])

%% Execution time
Without_counts = Results.ExTime(4, :);  
With_counts = Results.ExTime(5, :);  
data = [Without_counts; With_counts]';
figure;
b = bar(data, 'grouped'); 
b(1).FaceColor = [0.8980 0.4902 0.4667]; 
b(2).FaceColor = [0.3686 0.7804 0.8500];
set(gca, 'XTickLabel', {'5','10','15','20','25'});
xlabel('No of Tasks', 'FontSize', 14);
ylabel('Execution Time (S)', 'FontSize', 14);
legend({'AZOA','URV-AZOA'}, 'Location', 'northoutside', 'Orientation', 'horizontal');
grid on;
box off;
set(gca, 'Color', [0.95 0.95 0.95]); 
set(gcf, 'Color', [1 1 1]); 
print('-dtiff', '-r300', ['.\Results\', 'Channel vs Execution time'])

%% Makespan
Without_counts = Results.Makespan(4, :);  
With_counts = Results.Makespan(5, :);  
data = [Without_counts; With_counts]';
figure;
b = bar(data, 'grouped'); 
b(1).FaceColor = [0.8980 0.4902 0.4667]; 
b(2).FaceColor = [0.3686 0.7804 0.8500];
set(gca, 'XTickLabel', {'5','10','15','20','25'});
xlabel('No of Tasks', 'FontSize', 14);
ylabel('Makespan', 'FontSize', 14);
legend({'AZOA','URV-AZOA'}, 'Location', 'northoutside', 'Orientation', 'horizontal');
grid on;
box off;
set(gca, 'Color', [0.95 0.95 0.95]); 
set(gcf, 'Color', [1 1 1]); 
print('-dtiff', '-r300', ['.\Results\', 'Channel vs Makespan'])

%% Scalability
Without_counts = Results.link_scala(4, :);  
With_counts = Results.link_scala(5, :);  
data = [Without_counts; With_counts]';
figure;
b = bar(data, 'grouped'); 
b(1).FaceColor = [0.8980 0.4902 0.4667]; 
b(2).FaceColor = [0.3686 0.7804 0.8500];
set(gca, 'XTickLabel', {'5','10','15','20','25'});
xlabel('No of Tasks', 'FontSize', 14);
ylabel('Scalability', 'FontSize', 14);
legend({'AZOA','URV-AZOA'}, 'Location', 'northoutside', 'Orientation', 'horizontal');
grid on;
box off;
set(gca, 'Color', [0.95 0.95 0.95]); 
set(gcf, 'Color', [1 1 1]); 
print('-dtiff', '-r300', ['.\Results\', 'Channel vs Scalability'])

%% Active Server Counts
Without_counts = Results.ActSer(4, :);  
With_counts = Results.ActSer(5, :);  
data = [Without_counts; With_counts]';
figure;
b = bar(data, 'grouped'); 
b(1).FaceColor = [0.8980 0.4902 0.4667]; 
b(2).FaceColor = [0.3686 0.7804 0.8500];
set(gca, 'XTickLabel', {'5','10','15','20','25'});
xlabel('No of Tasks', 'FontSize', 14);
ylabel('Active Server Count', 'FontSize', 14);
legend({'AZOA','URV-AZOA'}, 'Location', 'northoutside', 'Orientation', 'horizontal');
grid on;
box off;
set(gca, 'Color', [0.95 0.95 0.95]); 
set(gcf, 'Color', [1 1 1]); 
print('-dtiff', '-r300', ['.\Results\', 'Channel vs Active Server Counts'])

%% Total cost
Without_counts = Results.Total_cost(4, :);  
With_counts = Results.Total_cost(5, :);  
data = [Without_counts; With_counts]';
figure;
b = bar(data, 'grouped'); 
b(1).FaceColor = [0.8980 0.4902 0.4667]; 
b(2).FaceColor = [0.3686 0.7804 0.8500];
set(gca, 'XTickLabel', {'5','10','15','20','25'});
xlabel('No of Tasks', 'FontSize', 14);
ylabel('Total cost', 'FontSize', 14);
legend({'AZOA','URV-AZOA'}, 'Location', 'northoutside', 'Orientation', 'horizontal');
grid on;
box off;
set(gca, 'Color', [0.95 0.95 0.95]); 
set(gcf, 'Color', [1 1 1]); 
print('-dtiff', '-r300', ['.\Results\', 'Channel vs Total cost'])

%% Energy Consumption 
Without_counts = Results.Energy_Consumption(4, :);  
With_counts = Results.Energy_Consumption(5, :);  
data = [Without_counts; With_counts]';
figure;
b = bar(data, 'grouped'); 
b(1).FaceColor = [0.8980 0.4902 0.4667]; 
b(2).FaceColor = [0.3686 0.7804 0.8500];
set(gca, 'XTickLabel', {'5','10','15','20','25'});
xlabel('No of Tasks', 'FontSize', 14);
ylabel(' Energy Consumption (J)', 'FontSize', 14);
legend({'AZOA','URV-AZOA'}, 'Location', 'northoutside', 'Orientation', 'horizontal');
grid on;
box off;
set(gca, 'Color', [0.95 0.95 0.95]); 
set(gcf, 'Color', [1 1 1]); 
print('-dtiff', '-r300', ['.\Results\', 'Channel vs  Energy Consumption '])


%% Residual Energy 
Without_counts = Results.Residual_Energy(4, :);  
With_counts = Results.Residual_Energy(5, :);  
data = [Without_counts; With_counts]';
figure;
b = bar(data, 'grouped'); 
b(1).FaceColor = [0.8980 0.4902 0.4667]; 
b(2).FaceColor = [0.3686 0.7804 0.8500];
set(gca, 'XTickLabel', {'5','10','15','20','25'});
xlabel('No of Tasks', 'FontSize', 14);
ylabel('Residual Energy (J)', 'FontSize', 14);
legend({'AZOA','URV-AZOA'}, 'Location', 'northoutside', 'Orientation', 'horizontal');
grid on;
box off;
set(gca, 'Color', [0.95 0.95 0.95]); 
set(gcf, 'Color', [1 1 1]); 
print('-dtiff', '-r300', ['.\Results\', 'Channel vs  Residual Energy'])


%% Total Completion time 
Without_counts = Results.TCT(4, :);  
With_counts = Results.TCT(5, :);  
data = [Without_counts; With_counts]';
figure;
b = bar(data, 'grouped'); 
b(1).FaceColor = [0.8980 0.4902 0.4667]; 
b(2).FaceColor = [0.3686 0.7804 0.8500];
set(gca, 'XTickLabel', {'5','10','15','20','25'});
xlabel('No of Tasks', 'FontSize', 14);
ylabel('Total Completion Time (S)', 'FontSize', 14);
legend({'AZOA','URV-AZOA'}, 'Location', 'northoutside', 'Orientation', 'horizontal');
grid on;
box off;
set(gca, 'Color', [0.95 0.95 0.95]); 
set(gcf, 'Color', [1 1 1]); 
print('-dtiff', '-r300', ['.\Results\', 'Channel vs  Total Completion time '])

%% Average Waiting time
Without_counts = Results.AWT(4, :);  
With_counts = Results.AWT(5, :);  
data = [Without_counts; With_counts]';
figure;
b = bar(data, 'grouped'); 
b(1).FaceColor = [0.8980 0.4902 0.4667]; 
b(2).FaceColor = [0.3686 0.7804 0.8500];
set(gca, 'XTickLabel', {'5','10','15','20','25'});
xlabel('No of Tasks', 'FontSize', 14);
ylabel('Average Waiting Time (S)', 'FontSize', 14);
legend({'AZOA','URV-AZOA'}, 'Location', 'northoutside', 'Orientation', 'horizontal');
grid on;
box off;
set(gca, 'Color', [0.95 0.95 0.95]); 
set(gcf, 'Color', [1 1 1]); 
print('-dtiff', '-r300', ['.\Results\', 'Channel vs  Average Waiting time'])
end
