.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$SoundAndVibrationKey;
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
    name = "SoundAndVibrationKey"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist ALARM_VOLUME:Ljava/lang/String; = "9"

.field public static final whitelist ALLOW_USER_EDIT_SOUND:Ljava/lang/String; = "2"

.field public static final whitelist ALLOW_USER_EDIT_VIBRATION:Ljava/lang/String; = "4"

.field public static final whitelist CALL_VOLUME:Ljava/lang/String; = "6"

.field public static final whitelist MEDIA_VOLUME:Ljava/lang/String; = "5"

.field public static final whitelist MUTE_SOUNDS:Ljava/lang/String; = "1"

.field public static final whitelist NOTIFICATION_VOLUME:Ljava/lang/String; = "8"

.field public static final whitelist POLICY_ENABLE:Ljava/lang/String; = "0"

.field public static final whitelist RING_VOLUME:Ljava/lang/String; = "7"

.field public static final whitelist VIBRATION_DISABLE:Ljava/lang/String; = "3"
