
function varargout = digit_recognition_gui(varargin)
% Bilingual MFCC-DTW Spoken Digit Recognition

gui_Singleton = 1;
gui_State = struct('gui_Name', mfilename, ...
                   'gui_Singleton', gui_Singleton, ...
                   'gui_OpeningFcn', @digit_recognition_gui_OpeningFcn, ...
                   'gui_OutputFcn', @digit_recognition_gui_OutputFcn, ...
                   'gui_LayoutFcn', [], ...
                   'gui_Callback', []);

if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end


function digit_recognition_gui_OpeningFcn(hObject, eventdata, handles, varargin)

handles.output = hObject;

% English GUI labels
set(hObject, 'Name', 'Bilingual MFCC-DTW Recognition');
set(hObject, 'NumberTitle', 'off');

set(handles.pushbutton1, 'String', 'Train');
set(handles.pushbutton2, 'String', 'Record');
set(handles.pushbutton3, 'String', 'Recognize');

% Main title
hTitle = findobj(hObject, 'Type', 'uicontrol', ...
    'Style', 'text');

for k = 1:numel(hTitle)
    if contains(string(get(hTitle(k),'String')), '语音识别')
        set(hTitle(k), ...
    'String', 'MFCC-DTW Digit Recognition', ...
    'Units', 'normalized', ...
    'Position', [0.05 0.85 0.90 0.10], ...
    'HorizontalAlignment', 'center', ...
    'FontSize', 16, ...
    'FontWeight', 'bold');
    end
end

% Language selection label
uicontrol('Parent', hObject, ...
    'Style', 'text', ...
    'String', 'Language:', ...
    'Units', 'normalized', ...
    'Position', [0.32 0.72 0.18 0.06], ...
    'FontSize', 11, ...
    'BackgroundColor', get(hObject,'Color'));

% Language selection menu
handles.languageMenu = uicontrol( ...
    'Parent', hObject, ...
    'Style', 'popupmenu', ...
    'String', {'English','Chinese (Mandarin)'}, ...
    'Value', 1, ...
    'Units', 'normalized', ...
    'Position', [0.51 0.72 0.35 0.07], ...
    'FontSize', 11, ...
    'BackgroundColor', 'white', ...
    'Callback', @language_Callback);

% Default language
handles.language = 'English';

set(handles.edit2, 'String', 'Ready - English');
set(handles.edit2, 'FontSize', 12);

guidata(hObject, handles);


function varargout = digit_recognition_gui_OutputFcn(hObject, eventdata, handles)

varargout{1} = handles.output;


% Language selection callback
function language_Callback(hObject, eventdata)

handles = guidata(hObject);

if get(hObject, 'Value') == 1
    handles.language = 'English';
else
    handles.language = 'Chinese';
end

set(handles.edit2, 'String', ...
    ['Ready - ' handles.language]);

guidata(hObject, handles);


% Train button
function pushbutton1_Callback(hObject, eventdata, handles)

handles = guidata(hObject);

set(handles.edit2, 'String', ...
    ['Training ' handles.language ' templates...']);
drawnow;

try
    train_templates(handles.language);

    set(handles.edit2, 'String', ...
        [handles.language ' training completed!']);

catch ME
    errordlg(sprintf('Training error: %s', ME.message), ...
        'Error');

    set(handles.edit2, 'String', 'Training failed');
end


% Record button
function pushbutton2_Callback(hObject, eventdata, handles)

handles = guidata(hObject);

set(handles.edit2, 'String', ...
    ['Recording - ' handles.language '...']);
drawnow;

try
    record_audio();

    set(handles.edit2, 'String', ...
        'Recording completed!');

catch ME
    errordlg(sprintf('Recording error: %s', ME.message), ...
        'Error');

    set(handles.edit2, 'String', 'Recording failed');
end


% Recognize button
function pushbutton3_Callback(hObject, eventdata, handles)

handles = guidata(hObject);

set(handles.edit2, 'String', ...
    ['Recognizing ' handles.language ' digit...']);
drawnow;

try
    capturedOutput = evalc('recognize_digit(handles.language)');

    set(handles.edit2, 'String', capturedOutput);

catch ME
    errordlg(sprintf('Recognition error: %s', ME.message), ...
        'Error');

    set(handles.edit2, 'String', 'Recognition failed');
end


function txtStatus_Callback(hObject, eventdata, handles)


function text_CreateFcn(hObject, eventdata, handles)

if ispc && isequal(get(hObject,'BackgroundColor'), ...
        get(0,'defaultUicontrolBackgroundColor'))

    set(hObject,'BackgroundColor','white');
end


function edit2_Callback(hObject, eventdata, handles)


function edit2_CreateFcn(hObject, eventdata, handles)

if ispc && isequal(get(hObject,'BackgroundColor'), ...
        get(0,'defaultUicontrolBackgroundColor'))

    set(hObject,'BackgroundColor','white');
end
