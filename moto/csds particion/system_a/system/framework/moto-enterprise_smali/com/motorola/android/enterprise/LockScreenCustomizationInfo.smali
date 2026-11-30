.class public Lcom/motorola/android/enterprise/LockScreenCustomizationInfo;
.super Ljava/lang/Object;
.source "LockScreenCustomizationInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/android/enterprise/LockScreenCustomizationInfo$LockScreenFeature;,
        Lcom/motorola/android/enterprise/LockScreenCustomizationInfo$State;
    }
.end annotation


# static fields
.field public static final PEEK_DISPLAY_FEATURE:I = 0x1

.field public static final SCREEN_SAVER_FEATURE:I = 0x0

.field public static final SHOW_DEVICE_CONTROLS_FEATURE:I = 0x3

.field public static final SHOW_WALLET_FEATURE:I = 0x2

.field public static final STATE_ALWAYS_OFF:I = 0x2

.field public static final STATE_ALWAYS_ON:I = 0x1

.field public static final STATE_USER_DEFINED:I = 0x3


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
