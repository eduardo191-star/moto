.class public final Landroid/ranging/wifi/pd/WifiPdConstants;
.super Ljava/lang/Object;
.source "WifiPdConstants.java"


# static fields
.field public static final blacklist CHANNEL_1:I = 0x96c

.field public static final blacklist CHANNEL_11:I = 0x99e

.field public static final blacklist CHANNEL_153:I = 0x1685

.field public static final blacklist CHANNEL_157:I = 0x1699

.field public static final blacklist CHANNEL_161:I = 0x16ad

.field public static final blacklist CHANNEL_165:I = 0x16c1

.field public static final blacklist CHANNEL_36:I = 0x143c

.field public static final blacklist CHANNEL_40:I = 0x1450

.field public static final blacklist CHANNEL_44:I = 0x1464

.field public static final blacklist CHANNEL_48:I = 0x1478

.field private static final blacklist FREQUENT_INTERVAL_MS:I = 0x78

.field public static final blacklist IEEE_802_11AZ:I = 0x2

.field public static final blacklist IEEE_802_11MC:I = 0x1

.field private static final blacklist INFREQUENT_INTERVAL_MS:I = 0x258

.field private static final blacklist NORMAL_INTERVAL_MS:I = 0xf0


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getIntervalInMs(I)I
    .registers 2
    .param p0, "updateRate"    # I

    .line 56
    packed-switch p0, :pswitch_data_c

    .line 64
    const/16 v0, 0xf0

    return v0

    .line 58
    :pswitch_6
    const/16 v0, 0x78

    return v0

    .line 61
    :pswitch_9
    const/16 v0, 0x258

    return v0

    :pswitch_data_c
    .packed-switch 0x2
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method public static blacklist getUpdateRateFromMs(I)I
    .registers 2
    .param p0, "rangingInterval"    # I

    .line 70
    sparse-switch p0, :sswitch_data_a

    .line 78
    const/4 v0, 0x1

    return v0

    .line 75
    :sswitch_5
    const/4 v0, 0x2

    return v0

    .line 72
    :sswitch_7
    const/4 v0, 0x3

    return v0

    nop

    :sswitch_data_a
    .sparse-switch
        0x78 -> :sswitch_7
        0x258 -> :sswitch_5
    .end sparse-switch
.end method
