
function train_templates(language)
% Train MFCC templates for English or Chinese digits

% Default language
if nargin < 1
    language = 'English';
end

% Select training dataset
switch lower(language)
    case 'english'
        sampleFolder = 'EnglishSamples';
    case 'chinese'
        sampleFolder = 'MySamples';
    otherwise
        error('Unsupported language.');
end

% Training parameters
numTemplatesPerDigit = 4;
digits = 0:9;

% Initialize template database
templateDatabase = cell(length(digits), 1);

% Extract MFCC features from all training samples
for digit = digits

    for templateNum = 1:numTemplatesPerDigit

        filename = fullfile(sampleFolder, ...
            sprintf('%d_%d.wav', digit, templateNum));

        % Check whether the audio file exists
        if ~isfile(filename)
            error('Training file not found: %s', filename);
        end

        % Extract MFCC features
        mfccFeatures = extract_mfcc(filename);

        % Store transposed features
        templateDatabase{digit+1}{templateNum} = ...
            mfccFeatures';

    end
end

% Save the selected language database
switch lower(language)

    case 'english'
        englishDatabase = templateDatabase;
        save('englishDatabase.mat', 'englishDatabase');

    case 'chinese'
        myDatabase = templateDatabase;
        save('myDatabase.mat', 'myDatabase');

end

fprintf('%s template training completed!\n', language);

end
