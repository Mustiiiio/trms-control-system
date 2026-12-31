%TRANSFER FUNCTİONS
num_pitch = b1;
den_pitch = [I1 B1 Mg];
G_pitch = tf(num_pitch,den_pitch); % Transfer Function of Pitch

num_yaw1 = b2;
den_yaw1 = [I2 B2 Kp];
G_yaw1   = tf(num_yaw1,den_yaw1); % Transfer Function of Yaw1 (G1(s))


num_yaw2 = [T0  1];
den_yaw2 = [I2  B2  Kp];
G_yaw2   = tf(num_yaw2,den_yaw2)*-kc*b1/(Tp + 1); % Transfer Function of Yaw2 (G2(s))

num_yaw3 = Kp;
den_yaw3 = [I2 B2 Kp];
G_yaw3   = tf(num_yaw3,den_yaw3); % Transfer Function of Yaw3 (G3(s))


% STATE SPACE REPRESENTATİON;

A_pitch = [0 , 1 ; -Mg/I1 , -B1/I1];
B_pitch = [0 ; b1/I1];
C_pitch = [1 , 0];
D_pitch = 0;

SS_pitch = ss(A_pitch,B_pitch,C_pitch,D_pitch); % State Space of Pitch 

A_yaw = [0 , 1 , 0 ; -Kp/I2 , -B2/I2 , -1/I2 ; 0 , 0 , -1/Tp];
B_yaw = [0 , 0 , 0 ; b2/I2 , 0 , Kp/I2 ; 0 , kc*b1*(T0+1)/Tp , 0];
C_yaw = [1 , 0 , 0];
D_yaw = [0 , 0 , 0]; 

SS_yaw = ss(A_yaw,B_yaw,C_yaw,D_yaw); % State Space of Yaw





