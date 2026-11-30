.class public abstract Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub;
.super Landroid/os/Binder;
.source "IMotoRpmbHardware.java"

# interfaces
.implements Lmotorola/hardware/rpmb/IMotoRpmbHardware;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmotorola/hardware/rpmb/IMotoRpmbHardware;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_disablePayJoyAccess:I = 0x3

.field static final blacklist TRANSACTION_enablePayJoyAccess:I = 0x2

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_isPayJoyAccessEnabled:I = 0x1


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 48
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 49
    invoke-virtual {p0}, Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub;->markVintfStability()V

    .line 50
    sget-object v0, Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 51
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lmotorola/hardware/rpmb/IMotoRpmbHardware;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 58
    if-nez p0, :cond_4

    .line 59
    const/4 v0, 0x0

    return-object v0

    .line 61
    :cond_4
    sget-object v0, Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 62
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lmotorola/hardware/rpmb/IMotoRpmbHardware;

    if-eqz v1, :cond_14

    .line 63
    move-object v1, v0

    check-cast v1, Lmotorola/hardware/rpmb/IMotoRpmbHardware;

    return-object v1

    .line 65
    :cond_14
    new-instance v1, Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub$Proxy;

    invoke-direct {v1, p0}, Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 74
    sparse-switch p0, :sswitch_data_14

    .line 98
    const/4 v0, 0x0

    return-object v0

    .line 90
    :sswitch_5
    const-string v0, "getInterfaceVersion"

    return-object v0

    .line 94
    :sswitch_8
    const-string v0, "getInterfaceHash"

    return-object v0

    .line 86
    :sswitch_b
    const-string v0, "disablePayJoyAccess"

    return-object v0

    .line 82
    :sswitch_e
    const-string v0, "enablePayJoyAccess"

    return-object v0

    .line 78
    :sswitch_11
    const-string v0, "isPayJoyAccessEnabled"

    return-object v0

    :sswitch_data_14
    .sparse-switch
        0x1 -> :sswitch_11
        0x2 -> :sswitch_e
        0x3 -> :sswitch_b
        0xfffffe -> :sswitch_8
        0xffffff -> :sswitch_5
    .end sparse-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 69
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 261
    const v0, 0xfffffe

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 105
    invoke-static {p1}, Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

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

    .line 109
    sget-object v0, Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 110
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 111
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 113
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 114
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 115
    return v2

    .line 117
    :cond_16
    if-ne p1, v1, :cond_23

    .line 118
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 119
    invoke-virtual {p0}, Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 120
    return v2

    .line 122
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 123
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 124
    invoke-virtual {p0}, Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 125
    return v2

    .line 127
    :cond_33
    packed-switch p1, :pswitch_data_50

    .line 148
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 143
    :pswitch_3b
    invoke-virtual {p0}, Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub;->disablePayJoyAccess()V

    .line 144
    goto :goto_4e

    .line 138
    :pswitch_3f
    invoke-virtual {p0}, Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub;->enablePayJoyAccess()V

    .line 139
    goto :goto_4e

    .line 131
    :pswitch_43
    invoke-virtual {p0}, Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub;->isPayJoyAccessEnabled()Z

    move-result v1

    .line 132
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 133
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 134
    nop

    .line 151
    .end local v1    # "_result":Z
    :goto_4e
    return v2

    nop

    :pswitch_data_50
    .packed-switch 0x1
        :pswitch_43
        :pswitch_3f
        :pswitch_3b
    .end packed-switch
.end method
