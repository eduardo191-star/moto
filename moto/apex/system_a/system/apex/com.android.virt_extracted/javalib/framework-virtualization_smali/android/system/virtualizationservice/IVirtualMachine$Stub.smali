.class public abstract Landroid/system/virtualizationservice/IVirtualMachine$Stub;
.super Landroid/os/Binder;
.source "IVirtualMachine.java"

# interfaces
.implements Landroid/system/virtualizationservice/IVirtualMachine;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/system/virtualizationservice/IVirtualMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/system/virtualizationservice/IVirtualMachine$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_connectVsock:I = 0x7

.field static final blacklist TRANSACTION_getCid:I = 0x1

.field static final blacklist TRANSACTION_getState:I = 0x2

.field static final blacklist TRANSACTION_onTrimMemory:I = 0x6

.field static final blacklist TRANSACTION_registerCallback:I = 0x3

.field static final blacklist TRANSACTION_start:I = 0x4

.field static final blacklist TRANSACTION_stop:I = 0x5


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 60
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 61
    const-string v0, "android.system.virtualizationservice.IVirtualMachine"

    invoke-virtual {p0, p0, v0}, Landroid/system/virtualizationservice/IVirtualMachine$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 62
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/system/virtualizationservice/IVirtualMachine;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 69
    if-nez p0, :cond_4

    .line 70
    const/4 v0, 0x0

    return-object v0

    .line 72
    :cond_4
    const-string v0, "android.system.virtualizationservice.IVirtualMachine"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 73
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/system/virtualizationservice/IVirtualMachine;

    if-eqz v1, :cond_14

    .line 74
    move-object v1, v0

    check-cast v1, Landroid/system/virtualizationservice/IVirtualMachine;

    return-object v1

    .line 76
    :cond_14
    new-instance v1, Landroid/system/virtualizationservice/IVirtualMachine$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/system/virtualizationservice/IVirtualMachine$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 80
    return-object p0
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

    .line 84
    const-string v0, "android.system.virtualizationservice.IVirtualMachine"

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
    packed-switch p1, :pswitch_data_76

    .line 150
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 141
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 142
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 143
    invoke-virtual {p0, v2}, Landroid/system/virtualizationservice/IVirtualMachine$Stub;->connectVsock(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    .line 144
    .local v3, "_result":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 145
    invoke-virtual {p3, v3, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 146
    goto :goto_74

    .line 132
    .end local v2    # "_arg0":I
    .end local v3    # "_result":Landroid/os/ParcelFileDescriptor;
    :pswitch_30
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 133
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 134
    invoke-virtual {p0, v2}, Landroid/system/virtualizationservice/IVirtualMachine$Stub;->onTrimMemory(I)V

    .line 135
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 136
    goto :goto_74

    .line 125
    .end local v2    # "_arg0":I
    :pswitch_3e
    invoke-virtual {p0}, Landroid/system/virtualizationservice/IVirtualMachine$Stub;->stop()V

    .line 126
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 127
    goto :goto_74

    .line 119
    :pswitch_45
    invoke-virtual {p0}, Landroid/system/virtualizationservice/IVirtualMachine$Stub;->start()V

    .line 120
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 121
    goto :goto_74

    .line 111
    :pswitch_4c
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/system/virtualizationservice/IVirtualMachineCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/system/virtualizationservice/IVirtualMachineCallback;

    move-result-object v2

    .line 112
    .local v2, "_arg0":Landroid/system/virtualizationservice/IVirtualMachineCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 113
    invoke-virtual {p0, v2}, Landroid/system/virtualizationservice/IVirtualMachine$Stub;->registerCallback(Landroid/system/virtualizationservice/IVirtualMachineCallback;)V

    .line 114
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 115
    goto :goto_74

    .line 103
    .end local v2    # "_arg0":Landroid/system/virtualizationservice/IVirtualMachineCallback;
    :pswitch_5e
    invoke-virtual {p0}, Landroid/system/virtualizationservice/IVirtualMachine$Stub;->getState()I

    move-result v2

    .line 104
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 105
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 106
    goto :goto_74

    .line 96
    .end local v2    # "_result":I
    :pswitch_69
    invoke-virtual {p0}, Landroid/system/virtualizationservice/IVirtualMachine$Stub;->getCid()I

    move-result v2

    .line 97
    .restart local v2    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 98
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 99
    nop

    .line 153
    .end local v2    # "_result":I
    :goto_74
    return v1

    nop

    :pswitch_data_76
    .packed-switch 0x1
        :pswitch_69
        :pswitch_5e
        :pswitch_4c
        :pswitch_45
        :pswitch_3e
        :pswitch_30
        :pswitch_1e
    .end packed-switch
.end method
