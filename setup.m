function setup()
% SETUP Configure MATLAB paths for PCB Defect Inspection.
%
% Run this function from the repository root before
% executing experiments or launching the inspection app.

    root = fileparts(mfilename('fullpath'));

    % Core algorithm directories
    addpath(fullfile(root, 'src', 'detection'));
    addpath(fullfile(root, 'src', 'restoration'));
    addpath(fullfile(root, 'src', 'camera'));

    % Experiments and project utilities
    addpath(fullfile(root, 'experiments'));
    addpath(fullfile(root, 'scripts'));

    % Check required toolbox
    if ~license('test', 'image_toolbox')
        warning('Image Processing Toolbox is required.');
    end

    fprintf('\nPCB Defect Inspection\n');
    fprintf('---------------------\n');
    fprintf('Project paths configured successfully.\n\n');

    fprintf('Dataset preparation:\n');
    fprintf('  prepare_deeppcb(sourceDir)\n\n');

    fprintf('Available experiments:\n');
    fprintf('  main             - Baseline evaluation\n');
    fprintf('  stress_test      - Robustness evaluation\n');
    fprintf('  morphology_demo  - Morphological validation\n');
    fprintf('  color_test       - Colour-space analysis\n');
    fprintf('  photo_test       - Physical board inspection\n');
    fprintf('  save_outputs     - Generate detection outputs\n\n');

    fprintf('Interactive application:\n');
    fprintf('  pcb_app          - PCB inspection GUI\n\n');

end
