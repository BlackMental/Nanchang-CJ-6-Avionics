--init.lua
--功能：初始化飞机状态：
--1、关闭驻车刹车，因为教六未装备

parking_brake_ratio=globalPropertyi("sim/cockpit2/controls/parking_brake_ratio")	--获取驻车刹车比例操作地址

set(parking_brake_ratio,0)															--关闭驻车刹车
