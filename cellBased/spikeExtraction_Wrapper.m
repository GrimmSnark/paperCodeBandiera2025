function spikeExtraction_Wrapper(folderPath, fileStartNo)
% This function runs calcium 'spike extraction on a full folder of
% recordings
% See also: spikeExtraction_v2
%
% Input- folderPath- folder path which contains .nd2 files from FLAME 
%                    system
%
%        fileStartNo - File number to start the wrapper on, DEFAULT == 1

%% Defaults
if nargin < 1 || isempty(folderPath)
    folderPath= uigetdir([],...
        'Image Folder Selector');
end

if nargin < 2 || isempty(fileStartNo)
    fileStartNo = 1;
end

%%
files = dir([folderPath '/*.mat']);
% files = dir([folderPath '**\*.mat']);
rmFlag = startsWith({files.name}, '._');
files(rmFlag) = [];

for i = fileStartNo:length(files)
    disp(['On file no. ' num2str(i) ' of ' num2str(length(files))])
    spikeExtraction(fullfile(files(i).folder,files(i).name));
end

end