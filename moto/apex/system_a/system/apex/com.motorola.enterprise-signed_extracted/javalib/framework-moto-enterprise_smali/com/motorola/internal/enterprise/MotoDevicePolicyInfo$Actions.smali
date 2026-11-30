.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$Actions;
.super Ljava/lang/Object;
.source "MotoDevicePolicyInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Actions"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist BRIGHTNESS_RESTRICTION_CHANGE:Ljava/lang/String; = "com.motorola.enterprise.BRIGHTNESS_RESTRICTION_CHANGE"

.field public static final whitelist LOCK_SCREEN_RESTRICTION_CHANGE:Ljava/lang/String; = "com.motorola.enterprise.LOCK_SCREEN_RESTRICTION_CHANGE"

.field public static final whitelist MOBILE_DATA_RESTRICTION_CHANGE:Ljava/lang/String; = "com.motorola.enterprise.MOBILE_DATA_RESTRICTION_CHANGE"

.field public static final whitelist SETTINGS_ACCESS_RESTRICTION_CHANGE:Ljava/lang/String; = "com.motorola.enterprise.SETTINGS_ACCESS_RESTRICTION_CHANGE"

.field public static final whitelist SOUND_AND_VIBRATION_RESTRICTION_CHANGE:Ljava/lang/String; = "com.motorola.enterprise.SOUND_AND_VIBRATION_RESTRICTION_CHANGE"

.field public static final whitelist WIFI_RESTRICTION_CHANGE:Ljava/lang/String; = "com.motorola.enterprise.WIFI_RESTRICTION_CHANGE"
