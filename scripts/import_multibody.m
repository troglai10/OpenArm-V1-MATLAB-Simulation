clear;
clc;

% Project path
root = fileparts(fileparts(mfilename('fullpath')));

% URDF path
urdfFile = fullfile(root, 'urdf', 'openarm_v1.urdf');

% Model directory
modelDir = fullfile(root, 'models');

if ~exist(modelDir, 'dir')
    mkdir(modelDir);
end

cd(modelDir);

% Import URDF into Simscape Multibody
smimport(urdfFile, 'ModelName', 'openarm_multibody');