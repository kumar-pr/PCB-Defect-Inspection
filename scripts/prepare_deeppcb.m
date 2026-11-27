function prepare_deeppcb(sourceDir)
% PREPARE_DEEPPCB Prepare the DeepPCB evaluation subset.
%
% Usage:
%   prepare_deeppcb('path/to/extracted/DeepPCB')
%
% Source:
%   https://github.com/tangsanli5201/DeepPCB

    if nargin < 1 || ~isfolder(sourceDir)
        error('Provide a valid extracted DeepPCB directory.');
    end

    root = fileparts(fileparts(mfilename('fullpath')));
    destination = fullfile(root, 'data', 'deeppcb');

    ids = {'20085291', '12100000', '44000011', ...
           '90100000', '50600050', '00041200', ...
           '12000001', '12300060', '13000198', ...
           '77000100', '92000111'};

    suffixes = {'_temp.jpg', '_test.jpg', '.txt'};
    files = cell(numel(ids) * numel(suffixes), 2);
    index = 0;

    % Locate all required files before copying.
    for i = 1:numel(ids)
        for j = 1:numel(suffixes)
            name = [ids{i}, suffixes{j}];
            matches = dir(fullfile(sourceDir, '**', name));
            matches = matches(~[matches.isdir]);

            if isempty(matches)
                error('Required dataset file missing: %s', name);
            elseif numel(matches) > 1
                error('Multiple copies found: %s', name);
            end

            index = index + 1;
            files{index, 1} = fullfile(matches(1).folder, name);
            files{index, 2} = name;
        end
    end

    if ~isfolder(destination)
        mkdir(destination);
    end

    % Copy the verified evaluation subset.
    for i = 1:size(files, 1)
        [success, message] = copyfile(files{i, 1}, ...
            fullfile(destination, files{i, 2}));

        if ~success
            error('Copy failed: %s', message);
        end

        fprintf('Copied: %s\n', files{i, 2});
    end

    fprintf('\nDataset preparation complete.\n');
    fprintf('Image pairs: %d\n', numel(ids));
    fprintf('Files copied: %d\n', index);
    fprintf('Destination: %s\n', destination);
end
