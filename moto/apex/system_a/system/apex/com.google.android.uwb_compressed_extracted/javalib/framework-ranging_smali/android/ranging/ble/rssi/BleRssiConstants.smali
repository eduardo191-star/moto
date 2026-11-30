.class public final Landroid/ranging/ble/rssi/BleRssiConstants;
.super Ljava/lang/Object;
.source "BleRssiConstants.java"


# static fields
.field private static final blacklist FREQUENT_INTERVAL_MS:I = 0x1f4

.field private static final blacklist INFREQUENT_INTERVAL_MS:I = 0xbb8

.field private static final blacklist NORMAL_INTERVAL_MS:I = 0x3e8


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getIntervalInMs(I)I
    .registers 2
    .param p0, "updateRate"    # I

    .line 40
    packed-switch p0, :pswitch_data_c

    .line 48
    const/16 v0, 0x3e8

    return v0

    .line 42
    :pswitch_6
    const/16 v0, 0x1f4

    return v0

    .line 45
    :pswitch_9
    const/16 v0, 0xbb8

    return v0

    :pswitch_data_c
    .packed-switch 0x2
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method
