.class public interface abstract Lcom/android/server/display/ITnAutomaticBrightnessControllerEx;
.super Ljava/lang/Object;
.source "ITnAutomaticBrightnessControllerEx.java"


# static fields
.field public static final DRE_FILE:Ljava/lang/String; = "/proc/lcd_info/disp_set_dre"

.field public static final DRE_OFF:Ljava/lang/String; = "0"

.field public static final DRE_ON:Ljava/lang/String; = "1"

.field public static final EXTRA_BRIGHTNESS_800_OFF:Ljava/lang/String; = "0"

.field public static final EXTRA_BRIGHTNESS_800_ON:Ljava/lang/String; = "1"

.field public static final EXTRA_BRIGHTNESS_FILE:Ljava/lang/String; = "/proc/lcd_info/extra_brightness"

.field public static final HBM_FILE:Ljava/lang/String; = "/proc/lcd_info/backlight_hbm"

.field public static final HBM_LIGHT_SENSOR_LUX:I = 0x2710

.field public static final HBM_OFF:Ljava/lang/String; = "0"

.field public static final HBM_ON:Ljava/lang/String; = "1"

.field public static final HBM_RUNNABLE_DELAYE_TIME:I = 0xc8

.field public static final HBM_TIME_INTERVAL:I = 0x898

.field public static final KEY_EXTRA_BRIGHTNESS:Ljava/lang/String; = "extra_brightness_enabled"

.field public static final KEY_SETTINGS_HBM:Ljava/lang/String; = "default_hbm_open"

.field public static final ULTRA_HBM_ON:Ljava/lang/String; = "2"


# virtual methods
.method public abstract setDisplayDevice(Lcom/android/server/display/DisplayDevice;)V
.end method

.method public abstract switchHBM(Ljava/lang/String;)V
.end method

.method public abstract updateDimStatus(ZI)V
.end method

.method public abstract updateHBMWhenLightSensorChange(JFLandroid/os/Handler;)V
.end method
