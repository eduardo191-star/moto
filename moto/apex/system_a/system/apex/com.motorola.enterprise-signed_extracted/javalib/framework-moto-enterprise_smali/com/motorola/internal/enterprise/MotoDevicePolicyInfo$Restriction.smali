.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$Restriction;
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
    name = "Restriction"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist READY_FOR_ALL_DISABLED:I = 0xe

.field public static final whitelist READY_FOR_APP_STREAMING_DISABLED:I = 0x6

.field public static final whitelist READY_FOR_CLIPBOARD_DISABLED:I = 0xd

.field public static final whitelist READY_FOR_CROSS_CONTROL:I = 0x10

.field public static final whitelist READY_FOR_DESKTOP_MODE_DISABLED:I = 0x7

.field public static final whitelist READY_FOR_DISPLAY_DISABLED:I = 0x4

.field public static final whitelist READY_FOR_FILE_TRANSFER_DISABLED:I = 0x2

.field public static final whitelist READY_FOR_GAME_MODE_DISABLED:I = 0xa

.field public static final whitelist READY_FOR_MIRROR_MODE_DISABLED:I = 0xc

.field public static final whitelist READY_FOR_PC_LOCK:I = 0xf

.field public static final whitelist READY_FOR_RDP_DISABLED:I = 0x3

.field public static final whitelist READY_FOR_SCREEN_TIMEOUT:I = 0x5

.field public static final whitelist READY_FOR_SHARE_MOBILE_DATA_DISABLED:I = 0x1

.field public static final whitelist READY_FOR_TV_MODE_DISABLED:I = 0x8

.field public static final whitelist READY_FOR_VIDEO_CHAT_MODE_DISABLED:I = 0x9

.field public static final whitelist READY_FOR_W365_MODE_DISABLED:I = 0xb
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist READY_FOR_W365_MODE_STATE:I = 0x11

.field public static final whitelist READY_FOR_WEBCAM_DISABLED:I
