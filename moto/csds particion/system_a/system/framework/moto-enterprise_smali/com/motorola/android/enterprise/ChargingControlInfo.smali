.class public Lcom/motorola/android/enterprise/ChargingControlInfo;
.super Ljava/lang/Object;
.source "ChargingControlInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/android/enterprise/ChargingControlInfo$ChargingControlFeature;,
        Lcom/motorola/android/enterprise/ChargingControlInfo$State;
    }
.end annotation


# static fields
.field public static final OPTIMIZED_CHARGING_CONTROL:I = 0x1

.field public static final OVERCHARGE_PROTECTION_CONTROL:I = 0x0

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
