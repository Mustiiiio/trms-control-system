%% This code is about PD controlling of the Twin Rotor Mimo System


     % D2,D3 and D18,D19 char types are the pin locations of the Ext.Int. Pins
     
     % count and count2 types are the counted rising edges of the encoder.
     
     % due to the counts variables are not in Angle unit, they are converted to angle
 % parameters as radian.
 

     % unit conversation process will be held on the outside of the while 1
 % for efficiency.
 
    % EN-A pin for pitch rotor
    % EN-B pin for yaw rotor
    
    % ARDUINO C Pin5 for Pitch Rotor, pwm
    % ARDUINO C Pin6 for Yaw Rotor, pwm
    
    % Arduino C at port COM5 is on Black Cable
    % Arduino B at port COM7 is on White Cable
    
 %% initials
    clear;
    clc;
    
 
    refCounter = 1;
    
    
    s = arduino('COM14','Mega2560','Libraries','rotaryEncoder'); % define arduino for yaw and pitch
   

    yawAngle   = rotaryEncoder(s,'D18','D19'); % define the interrupt pins
    pitchAngle = rotaryEncoder(s,'D2','D3'); % define the interrupt pins for 2. encoder



%% PID Parameters

    referPitch      = 70; % referance is 0.5 radian for pitch
    referYaw        = 100; % referance is 0.5 radian for yaw
    
    errorPitch      = 0 ; % error is initialized
    errorYaw        = 0 ; % error is initialized
    pitchDerivative = 0 ;
    yawDerivative   = 0 ;
    
    uPitch          = 0;
    uYaw            = 0;
    
    sampleTime      = 0.01; % 0.05 - 0.01
    
    kP_Pitch        = 1   ; % 0.05
    kI_Pitch        = 8   ; % 0.8 - 0.9 8
    kD_Pitch        = 5  ; % 0.1

    kP_Yaw          = 8   ; % 0.4 2
    kI_Yaw          = 4.5 ; % 0.5 2.7
    kD_Yaw          = 5   ; % 1.1
    
%     kP_Pitch =  0.007; % 0.02
%     kD_Pitch =  0.7;
%     kI_Pitch =  0.3;
%     
%     kP_Yaw   =  0.05; % 0.4
%     kD_Yaw   =  0.09; % 1.1
%     kI_Yaw   =  0.01; % 0.5
    
%     kP_Pitch =  0.007; % 0.02
%     kD_Pitch =  0.7;
%     kI_Pitch =  0.3;
%     kP_Yaw   =  0.05; % 0.4
%     kD_Yaw   =  0.5; % 1.1
%     kI_Yaw   =  0.01; % 0.5
    
    lagPitchError = 0;
    lagYawError   = 0;
    
    pitchIntegral = 0 ;
    yawIntegral   = 0 ;
    
    yawStop = 0;
    
    
 %% Directions and Optimizations
 
 if referPitch>=0                 % If desired pitch is positive,configure 
     writeDigitalPin(s,'D7',0);   % the motor driver pins.
     writeDigitalPin(s,'D6',1);
 else
     writeDigitalPin(s,'D7',1);   % If desired Pitch is negative, configure
     writeDigitalPin(s,'D6',0);   % the motor driver pins vice versa.
 end
 
 if referYaw>=0
     writeDigitalPin(s,'D8',0);  % If desired yaw is positive, configure the 
     writeDigitalPin(s,'D9',1);  % motor driver pins.
 else
     writeDigitalPin(s,'D8',1);  % If desired yaw is negative, configure the
     writeDigitalPin(s,'D9',0);  % motor dirver pins vice versa.
 end
 
%  if referPitch>0
%     pitchMaxAngle = 1.7150 - referPitch  ; % in Radian
%  else
%     pitchMaxAngle = abs(-0.5031) - referPitch ; % in Radian
%  end
%  if referYaw>0
%     yawMaxAngle   = 2.7612 - referPitch  ; % in Radian
%  else   
%     yawMaxAngle   = abs(-2.7612) - referPitch ; % in Radian
%  end
 
    initalPitchAngle = 0; % in Radian
    initalYawAngle   = 0; % in Radian
    
    pitchMaxAngle = referPitch;
    yawMaxAngle   = referYaw  ;


while 1
    
    
    
    [positionYaw,time]    = readCount(yawAngle)  ; % get the yaw Counts
    [positionPitch,time1] = readCount(pitchAngle); % get the pitch Counts
    
    positionYaw     ; % yaw Angle
    positionPitch   ;  % pitch Angle
    
        
    
    %% Error Signal calculation.
    
    pitchError    = (referPitch - positionPitch);    % error for pitch angle
    yawError      = (referYaw - positionYaw);    % error for yaw angle
    
    % Mapping Error Signal in an interval [0,1]
    
%     [pitchError1,yawError1] = map_alkm(pitchError,yawError,pitchMaxAngle,yawMaxAngle);
    
   %% PID Math     
    
    pitchDerivative     = kD_Pitch*(pitchError - lagPitchError)/sampleTime; % pitch derivative
    yawDerivative       = kD_Yaw*(yawError - lagYawError)/sampleTime    ; % yaw derivative
    
    if pitchError <= 0.3 && pitchError >= -0.3
        pitchIntegral    = kI_Pitch*((pitchError+lagPitchError)/2)*sampleTime+pitchIntegral; % pitch integral
    end
    yawIntegral         = kI_Yaw*((yawError+lagYawError)/2)*sampleTime+yawIntegral     ; % yaw integral
       
    pitchProportional   = kP_Pitch*pitchError;
    yawProportional     = kP_Yaw*yawError; 
    
    pitchDuty = pitchProportional + pitchDerivative + pitchIntegral; % kP*error + kD*error + kI*error
    yawDuty   = yawProportional + yawDerivative + yawIntegral            ; % kP*error + kD*error + kI*error
           
    lagPitchError = pitchError; % store the n-1'th time error
    lagYawError   = yawError  ; % store the n-1'th time error
    
    %disp('error proportional integral derivative duty');
    %disp([pitchError pitchProportional pitchIntegral pitchDerivative pitchDuty]);
    disp(['Encoder Yaw: ' num2str(positionYaw) ' | Encoder Pitch: ' num2str(positionPitch)]);
    pitchDutyArray(refCounter) = pitchDuty ;
    yawDutyArray(refCounter)   = yawDuty   ; 

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%   YAW    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    if yawDuty>0
        writeDigitalPin(s,'D8',0);   
        writeDigitalPin(s,'D9',1);
        yawDirection = 1;

    elseif yawDuty<0
        writeDigitalPin(s,'D8',1);
        writeDigitalPin(s,'D9',0);
        yawDirection = 0;
        yawDuty = abs(yawDuty);
    else
        yawDuty = 0;
    end

    if yawDuty>=1
        yawDuty = 1;
    elseif yawDuty<0
        yawDuty = 0;
    end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%    
%%%%%%%%%%%%%%%%%%%%%%%%%% PITCH %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    pitchDuty = abs(pitchDuty)/8;
    
    if pitchDuty>=1
        pitchDuty=1;
    end
    
    
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%    
    
    if abs(yawError)<0.0064
        yawDuty = 0;
    end
    
    
    writePWMDutyCycle(s, 'D11', pitchDuty);
    writePWMDutyCycle(s, 'D10', yawDuty)  ;

    
    pitchArray(refCounter) = positionPitch ;
    yawArray(refCounter)   = positionYaw   ; 
    error1Array(refCounter) = pitchError;
    error2Array(refCounter) = yawError;
    refCounter             = refCounter + 1;
    
%     disp('pitchDuty:  yawDuty:  pitchAngle   yawAngle   ErrorP   ErrorY    yawDirection '); 
%     disp([pitchDuty yawDuty positionPitch positionYaw pitchError yawError yawDirection]); 

end
    
    


    
    
    