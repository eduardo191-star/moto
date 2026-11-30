.class public final Landroid/ranging/wifi/rtt/WifiRttConstants;
.super Ljava/lang/Object;
.source "WifiRttConstants.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/ranging/wifi/rtt/WifiRttConstants$RangingUpdateRate;
    }
.end annotation


# static fields
.field public static final blacklist FAST:I = 0x3

.field private static final blacklist FAST_INTERVAL_MS:I = 0x100

.field private static final blacklist FAST_PERIODIC_INTERVAL_MS:I = 0x80

.field public static final blacklist INFREQUENT:I = 0x2

.field private static final blacklist INFREQUENT_INTERVAL_MS:I = 0x2000

.field public static final blacklist NORMAL:I = 0x1

.field private static final blacklist NORMAL_INTERVAL_MS:I = 0x200

.field private static final blacklist NORMAL_PERIODIC_INTERVAL_MS:I = 0x100


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getIntervalMs(IZ)I
    .registers 3
    .param p0, "updateRate"    # I
    .param p1, "isPeriodicRangingHwFeatureEnabled"    # Z

    .line 55
    const/16 v0, 0x100

    packed-switch p0, :pswitch_data_16

    .line 64
    if-eqz p1, :cond_12

    goto :goto_14

    .line 57
    :pswitch_8
    if-eqz p1, :cond_d

    const/16 v0, 0x80

    goto :goto_e

    .line 58
    :cond_d
    nop

    .line 57
    :goto_e
    return v0

    .line 61
    :pswitch_f
    const/16 v0, 0x2000

    return v0

    .line 65
    :cond_12
    const/16 v0, 0x200

    .line 64
    :goto_14
    return v0

    nop

    :pswitch_data_16
    .packed-switch 0x2
        :pswitch_f
        :pswitch_8
    .end packed-switch
.end method
