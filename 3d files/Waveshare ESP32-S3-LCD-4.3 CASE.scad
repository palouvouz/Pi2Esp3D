$fn=64;

// ==========================================
// Waveshare ESP32-S3-LCD-4.3 PRO CASE V6-A
// Rear hidden screws
// PLA / Ender 3 V2 optimized
// ==========================================

PART=0;


// PCB
pcb_w=106;
pcb_h=68;
pcb_t=8.8;


// tolerance
clearance=0.5;


// case
wall=3;
back=3;
radius=6;


// LCD
screen_w=95.54;
screen_h=54.36;

screen_clearance=0.3;

screen_x=5.33;
screen_y=9.09;


// screws

boss_d=8;
boss_h=8;

screw_d=3.2;

counter_d=6.2;


// mounting holes real board

hole_x1=wall+4;
hole_x2=wall+102;

hole_y1=wall+4;
hole_y2=wall+64;



// ==========================================
// Rounded box
// ==========================================

module rounded_box(x,y,z,r)
{
hull()
{
for(px=[r,x-r])
for(py=[r,y-r])

translate([px,py,0])
cylinder(r=r,h=z);
}
}



// ==========================================
// Reinforced rear boss
// ==========================================

module back_boss(x,y)
{

translate([x,y,0])

difference()
{

union()
{

cylinder(d=boss_d,h=boss_h);


// ribs

for(a=[0:90:270])

rotate(a)

translate([0,-1,0])

cube([5,2,boss_h]);

}


translate([0,0,-1])

cylinder(
d=screw_d,
h=boss_h+2
);


// screw head pocket

translate([0,0,-0.1])

cylinder(
d=counter_d,
h=2.5
);


}

}



// ==========================================
// BACK CASE
// ==========================================

module back_case()
{

union()
{

difference()
{


rounded_box(

pcb_w+wall*2,

pcb_h+wall*2,

pcb_t+back,

radius

);



translate([wall-clearance/2,
wall-clearance/2,
back])

rounded_box(

pcb_w+clearance,

pcb_h+clearance,

pcb_t+1,

4

);




// UART

translate([-1,12,3])

cube([wall+2,16,8]);



// USB-C

translate([-1,30,3])

cube([wall+2,16,8]);



// MicroSD

translate([73,-1,4])

cube([16,wall+2,7]);



// BOOT

translate([51,-1,4])

cube([8,wall+2,6]);



// RESET

translate([61,-1,4])

cube([8,wall+2,6]);




// antenna

translate([17,49,7])

cube([32,18,6]);




// ventilation

for(i=[0:5])

translate([45+i*6,22,-1])

cube([3,18,back+2]);




// wall mount

translate([
wall+pcb_w/2,
wall+pcb_h-10,
-1
])

{

cylinder(d=8.5,h=back+2);

translate([-2.5,-8,0])

cube([5,8,back+2]);

}


}



// bosses

back_boss(hole_x1,hole_y1);
back_boss(hole_x2,hole_y1);
back_boss(hole_x1,hole_y2);
back_boss(hole_x2,hole_y2);



// cable relief

translate([-2,34,0])

cube([5,10,4]);


}

}



// ==========================================
// FRONT FRAME
// ==========================================

module front_frame()
{


difference()
{


rounded_box(

pcb_w+wall*2,

pcb_h+wall*2,

4,

radius

);



// LCD opening

translate([

wall+screen_x-screen_clearance/2,

wall+screen_y-screen_clearance/2,

-1

])

cube([

screen_w+screen_clearance,

screen_h+screen_clearance,

6

]);



// screw pockets

for(p=[

[hole_x1,hole_y1],

[hole_x2,hole_y1],

[hole_x1,hole_y2],

[hole_x2,hole_y2]

])


translate([p[0],p[1],0])

cylinder(

d=3.2,

h=2.5

);



}



// LCD lip

translate([

wall+screen_x-1,

wall+screen_y-1,

0

])


difference()
{

cube([

screen_w+2,

screen_h+2,

2

]);


translate([1,1,-1])

cube([

screen_w,

screen_h,

4

]);

}


}




// ==========================================
// OUTPUT
// ==========================================


if(PART==0)
{

back_case();


translate([0,0,18])

front_frame();

}


if(PART==1)

back_case();


if(PART==2)

front_frame();