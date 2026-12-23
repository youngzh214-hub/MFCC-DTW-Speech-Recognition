
function recognize_digit(language)
% Bilingual MFCC-DTW spoken digit recognition

% Default language
if nargin < 1
    language = 'English';
end

% Load the selected template database
switch lower(language)

    case 'english'
        load('englishDatabase.mat', 'englishDatabase');
        templateDatabase = englishDatabase;

        digitNames = {'Zero','One','Two','Three', ...
                      'Four','Five','Six','Seven', ...
                      'Eight','Nine'};

    case 'chinese'
        load('myDatabase.mat', 'myDatabase');
        templateDatabase = myDatabase;

        digitNames = {'零','一','二','三','四', ...
                      '五','六','七','八','九'};

    otherwise
        error('Unsupported language.');
end

% Extract features from the recorded speech
testFilename = 'ceshi.wav';
testMFCC = extract_mfcc(testFilename)';

% Initialize minimum distance and matching indices
minOverallDistance = inf;
minDigitIdx = -1;
minTemplateIdx = -1;

% Compare the recorded speech with all templates
for digitIdx = 1:length(templateDatabase)

    allTemplatesForThisDigit = ...
        templateDatabase{digitIdx};

    for templateIdx = 1:length(allTemplatesForThisDigit)

        templateMFCC = ...
            allTemplatesForThisDigit{templateIdx};

        % Skip empty templates
        if isempty(templateMFCC)
            continue;
        end

        % Calculate DTW distance
        [dtwDist, ~] = ...
            dtw_distance(testMFCC, templateMFCC);

        % Update the best matching template
        if dtwDist < minOverallDistance

            minOverallDistance = dtwDist;
            minDigitIdx = digitIdx;
            minTemplateIdx = templateIdx;

        end
    end
end

% Check for a valid recognition result
if minDigitIdx == -1
    error('No valid matching template was found.');
end

recognizedDigit = minDigitIdx - 1;

% Display recognition results
fprintf('Language: %s\n', language);

fprintf('Recognized digit: %d (%s)\n', ...
    recognizedDigit, digitNames{recognizedDigit+1});

fprintf('Min. DTW distance: %.2f\n', ...
    minOverallDistance);

fprintf('Matched template: %d\n', ...
    minTemplateIdx);

end
