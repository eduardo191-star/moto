.class public abstract Lcom/mediatek/smartratswitch/ISmartRatSwitch$Stub;
.super Landroid/os/Binder;
.source "ISmartRatSwitch.java"

# interfaces
.implements Lcom/mediatek/smartratswitch/ISmartRatSwitch;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/smartratswitch/ISmartRatSwitch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/smartratswitch/ISmartRatSwitch$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_configWokingMode:I = 0x5

.field static final blacklist TRANSACTION_forceDisable5G:I = 0x4

.field static final blacklist TRANSACTION_forceEnable5G:I = 0x3

.field static final blacklist TRANSACTION_getLastOperation:I = 0x2

.field static final blacklist TRANSACTION_resetKeepRatDuration:I = 0x7

.field static final blacklist TRANSACTION_resetNextTput:I = 0x9

.field static final blacklist TRANSACTION_setCustAppProperty:I = 0x1

.field static final blacklist TRANSACTION_setKeepRatDuration:I = 0x6

.field static final blacklist TRANSACTION_setNextTput:I = 0x8


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 60
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 61
    const-string v0, "com.mediatek.smartratswitch.ISmartRatSwitch"

    invoke-virtual {p0, p0, v0}, Lcom/mediatek/smartratswitch/ISmartRatSwitch$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 62
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lcom/mediatek/smartratswitch/ISmartRatSwitch;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 69
    if-nez p0, :cond_4

    .line 70
    const/4 v0, 0x0

    return-object v0

    .line 72
    :cond_4
    const-string v0, "com.mediatek.smartratswitch.ISmartRatSwitch"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 73
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/mediatek/smartratswitch/ISmartRatSwitch;

    if-eqz v1, :cond_14

    .line 74
    move-object v1, v0

    check-cast v1, Lcom/mediatek/smartratswitch/ISmartRatSwitch;

    return-object v1

    .line 76
    :cond_14
    new-instance v1, Lcom/mediatek/smartratswitch/ISmartRatSwitch$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/mediatek/smartratswitch/ISmartRatSwitch$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 80
    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 10
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 84
    const-string v0, "com.mediatek.smartratswitch.ISmartRatSwitch"

    .line 85
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 86
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 88
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 89
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 90
    return v1

    .line 92
    :cond_16
    packed-switch p1, :pswitch_data_a0

    .line 178
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 170
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 171
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 172
    invoke-virtual {p0, v2}, Lcom/mediatek/smartratswitch/ISmartRatSwitch$Stub;->resetNextTput(Ljava/lang/String;)V

    .line 173
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 174
    goto/16 :goto_9f

    .line 157
    .end local v2    # "_arg0":Ljava/lang/String;
    :pswitch_2d
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 159
    .restart local v2    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 161
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 162
    .local v4, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 163
    invoke-virtual {p0, v2, v3, v4}, Lcom/mediatek/smartratswitch/ISmartRatSwitch$Stub;->setNextTput(Ljava/lang/String;II)V

    .line 164
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 165
    goto :goto_9f

    .line 150
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":I
    :pswitch_43
    invoke-virtual {p0}, Lcom/mediatek/smartratswitch/ISmartRatSwitch$Stub;->resetKeepRatDuration()V

    .line 151
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 152
    goto :goto_9f

    .line 142
    :pswitch_4a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 143
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 144
    invoke-virtual {p0, v2}, Lcom/mediatek/smartratswitch/ISmartRatSwitch$Stub;->setKeepRatDuration(I)V

    .line 145
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 146
    goto :goto_9f

    .line 133
    .end local v2    # "_arg0":I
    :pswitch_58
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 134
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 135
    invoke-virtual {p0, v2}, Lcom/mediatek/smartratswitch/ISmartRatSwitch$Stub;->configWokingMode(I)V

    .line 136
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 137
    goto :goto_9f

    .line 124
    .end local v2    # "_arg0":I
    :pswitch_66
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 125
    .local v2, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 126
    invoke-virtual {p0, v2}, Lcom/mediatek/smartratswitch/ISmartRatSwitch$Stub;->forceDisable5G(Z)V

    .line 127
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 128
    goto :goto_9f

    .line 115
    .end local v2    # "_arg0":Z
    :pswitch_74
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 116
    .restart local v2    # "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 117
    invoke-virtual {p0, v2}, Lcom/mediatek/smartratswitch/ISmartRatSwitch$Stub;->forceEnable5G(Z)V

    .line 118
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 119
    goto :goto_9f

    .line 107
    .end local v2    # "_arg0":Z
    :pswitch_82
    invoke-virtual {p0}, Lcom/mediatek/smartratswitch/ISmartRatSwitch$Stub;->getLastOperation()I

    move-result v2

    .line 108
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 109
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 110
    goto :goto_9f

    .line 97
    .end local v2    # "_result":I
    :pswitch_8d
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 99
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 100
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 101
    invoke-virtual {p0, v2, v3}, Lcom/mediatek/smartratswitch/ISmartRatSwitch$Stub;->setCustAppProperty(Ljava/lang/String;I)V

    .line 102
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 103
    nop

    .line 181
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":I
    :goto_9f
    return v1

    :pswitch_data_a0
    .packed-switch 0x1
        :pswitch_8d
        :pswitch_82
        :pswitch_74
        :pswitch_66
        :pswitch_58
        :pswitch_4a
        :pswitch_43
        :pswitch_2d
        :pswitch_1e
    .end packed-switch
.end method
