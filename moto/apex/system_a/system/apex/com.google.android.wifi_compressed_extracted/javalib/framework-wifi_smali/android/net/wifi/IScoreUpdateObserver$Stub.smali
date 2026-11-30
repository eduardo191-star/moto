.class public abstract Landroid/net/wifi/IScoreUpdateObserver$Stub;
.super Landroid/os/Binder;
.source "IScoreUpdateObserver.java"

# interfaces
.implements Landroid/net/wifi/IScoreUpdateObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/IScoreUpdateObserver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/IScoreUpdateObserver$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_blocklistCurrentBssid:I = 0x5

.field static final blacklist TRANSACTION_notifyScoreUpdate:I = 0x1

.field static final blacklist TRANSACTION_notifyStatusUpdate:I = 0x3

.field static final blacklist TRANSACTION_requestNudOperation:I = 0x4

.field static final blacklist TRANSACTION_setPreEvaluationEnabled:I = 0x7

.field static final blacklist TRANSACTION_triggerUpdateOfWifiUsabilityStats:I = 0x2

.field static final blacklist TRANSACTION_unblockAllBssids:I = 0x6


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 52
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 53
    const-string v0, "android.net.wifi.IScoreUpdateObserver"

    invoke-virtual {p0, p0, v0}, Landroid/net/wifi/IScoreUpdateObserver$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 54
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IScoreUpdateObserver;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 61
    if-nez p0, :cond_4

    .line 62
    const/4 v0, 0x0

    return-object v0

    .line 64
    :cond_4
    const-string v0, "android.net.wifi.IScoreUpdateObserver"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 65
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/net/wifi/IScoreUpdateObserver;

    if-eqz v1, :cond_14

    .line 66
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/IScoreUpdateObserver;

    return-object v1

    .line 68
    :cond_14
    new-instance v1, Landroid/net/wifi/IScoreUpdateObserver$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/net/wifi/IScoreUpdateObserver$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 77
    packed-switch p0, :pswitch_data_1a

    .line 109
    const/4 v0, 0x0

    return-object v0

    .line 105
    :pswitch_5
    const-string v0, "setPreEvaluationEnabled"

    return-object v0

    .line 101
    :pswitch_8
    const-string v0, "unblockAllBssids"

    return-object v0

    .line 97
    :pswitch_b
    const-string v0, "blocklistCurrentBssid"

    return-object v0

    .line 93
    :pswitch_e
    const-string v0, "requestNudOperation"

    return-object v0

    .line 89
    :pswitch_11
    const-string v0, "notifyStatusUpdate"

    return-object v0

    .line 85
    :pswitch_14
    const-string v0, "triggerUpdateOfWifiUsabilityStats"

    return-object v0

    .line 81
    :pswitch_17
    const-string v0, "notifyScoreUpdate"

    return-object v0

    :pswitch_data_1a
    .packed-switch 0x1
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 72
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 299
    const/4 v0, 0x6

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 116
    invoke-static {p1}, Landroid/net/wifi/IScoreUpdateObserver$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 9
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 120
    const-string v0, "android.net.wifi.IScoreUpdateObserver"

    .line 121
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 122
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 124
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 125
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 126
    return v1

    .line 128
    :cond_16
    packed-switch p1, :pswitch_data_5c

    .line 183
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 177
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 178
    .local v2, "_arg0":Z
    invoke-virtual {p0, v2}, Landroid/net/wifi/IScoreUpdateObserver$Stub;->setPreEvaluationEnabled(Z)V

    .line 179
    goto :goto_5a

    .line 171
    .end local v2    # "_arg0":Z
    :pswitch_26
    invoke-virtual {p0}, Landroid/net/wifi/IScoreUpdateObserver$Stub;->unblockAllBssids()V

    .line 172
    goto :goto_5a

    .line 165
    :pswitch_2a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 166
    .local v2, "_arg0":I
    invoke-virtual {p0, v2}, Landroid/net/wifi/IScoreUpdateObserver$Stub;->blocklistCurrentBssid(I)V

    .line 167
    goto :goto_5a

    .line 158
    .end local v2    # "_arg0":I
    :pswitch_32
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 159
    .restart local v2    # "_arg0":I
    invoke-virtual {p0, v2}, Landroid/net/wifi/IScoreUpdateObserver$Stub;->requestNudOperation(I)V

    .line 160
    goto :goto_5a

    .line 149
    .end local v2    # "_arg0":I
    :pswitch_3a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 151
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 152
    .local v3, "_arg1":Z
    invoke-virtual {p0, v2, v3}, Landroid/net/wifi/IScoreUpdateObserver$Stub;->notifyStatusUpdate(IZ)V

    .line 153
    goto :goto_5a

    .line 142
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Z
    :pswitch_46
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 143
    .restart local v2    # "_arg0":I
    invoke-virtual {p0, v2}, Landroid/net/wifi/IScoreUpdateObserver$Stub;->triggerUpdateOfWifiUsabilityStats(I)V

    .line 144
    goto :goto_5a

    .line 133
    .end local v2    # "_arg0":I
    :pswitch_4e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 135
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 136
    .local v3, "_arg1":I
    invoke-virtual {p0, v2, v3}, Landroid/net/wifi/IScoreUpdateObserver$Stub;->notifyScoreUpdate(II)V

    .line 137
    nop

    .line 186
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":I
    :goto_5a
    return v1

    nop

    :pswitch_data_5c
    .packed-switch 0x1
        :pswitch_4e
        :pswitch_46
        :pswitch_3a
        :pswitch_32
        :pswitch_2a
        :pswitch_26
        :pswitch_1e
    .end packed-switch
.end method
