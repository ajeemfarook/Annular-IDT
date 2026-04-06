%% 1. Set Path and Folder
imageFolder = './400px_BB'; 

%% 2. Identify Files (Matches 'DF (1).tif' with the space)
% This looks for any file starting with 'DF' and containing '('
allFiles = dir(fullfile(imageFolder, 'DF (*)*')); 

% Filter out folders, keep only files
df_files = allFiles(~[allFiles.isdir]);

if isempty(df_files)
    % Display what is actually there for debugging
    disp('Contents detected in folder:');
    list = dir(imageFolder);
    disp({list.name}');
    error('Still no images found. Check if the folder name "./400px_BB" is correct.');
end

%% 3. Sort Images Numerically: DF (1) to DF (24)
% This correctly handles the space and the parentheses
[~, idx] = sort(cellfun(@(x) str2double(regexp(x, '\d+', 'match', 'once')), {df_files.name}));
df_files = df_files(idx);

numImages = length(df_files);
fprintf('Found %d images. Starting the stack...\n', numImages);

%% 4. Preallocate and Stack
% Read the first image to get dimensions
first_img = imread(fullfile(imageFolder, df_files(1).name));
[Nx, Ny] = size(first_img, [1, 2]);

% Create the I_Raw 3D matrix
I_Raw = zeros(Nx, Ny, numImages, 'double');

for k = 1:numImages
    img = imread(fullfile(imageFolder, df_files(k).name));
    
    % Grayscale conversion if needed
    if size(img, 3) == 3
        img = rgb2gray(img);
    end
    
    % Place into the 3D stack
    I_Raw(:,:,k) = double(img);
    fprintf('Added to stack: %s\n', df_files(k).name);
end

%% 5. Save for the Author Code
save('IRaw_onion.mat', 'I_Raw');
fprintf('\nSuccess! "IRaw_onion.mat" created with %d slices.\n', numImages);