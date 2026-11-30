.class public abstract Lcom/ct/ertclib/dc/aidl/V1_0/IDCSendDataCallback$Stub;
.super Landroid/os/Binder;
.source "IDCSendDataCallback.java"

# interfaces
.implements Lcom/ct/ertclib/dc/aidl/V1_0/IDCSendDataCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ct/ertclib/dc/aidl/V1_0/IDCSendDataCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ct/ertclib/dc/aidl/V1_0/IDCSendDataCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_onSendDataResult:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 33
    const-string v0, "com.ct.ertclib.dc.aidl.V1_0.IDCSendDataCallback"

    invoke-virtual {p0, p0, v0}, Lcom/ct/ertclib/dc/aidl/V1_0/IDCSendDataCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 34
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/ct/ertclib/dc/aidl/V1_0/IDCSendDataCallback;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 41
    if-nez p0, :cond_4

    .line 42
    const/4 v0, 0x0

    return-object v0

    .line 44
    :cond_4
    const-string v0, "com.ct.ertclib.dc.aidl.V1_0.IDCSendDataCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 45
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/ct/ertclib/dc/aidl/V1_0/IDCSendDataCallback;

    if-eqz v1, :cond_14

    .line 46
    move-object v1, v0

    check-cast v1, Lcom/ct/ertclib/dc/aidl/V1_0/IDCSendDataCallback;

    return-object v1

    .line 48
    :cond_14
    new-instance v1, Lcom/ct/ertclib/dc/aidl/V1_0/IDCSendDataCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/ct/ertclib/dc/aidl/V1_0/IDCSendDataCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 52
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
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

    .line 56
    const-string v0, "com.ct.ertclib.dc.aidl.V1_0.IDCSendDataCallback"

    .line 57
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 58
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 60
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 61
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 62
    return v1

    .line 64
    :cond_16
    packed-switch p1, :pswitch_data_32

    .line 79
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 69
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 71
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 72
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 73
    invoke-virtual {p0, v2, v3}, Lcom/ct/ertclib/dc/aidl/V1_0/IDCSendDataCallback$Stub;->onSendDataResult(ILjava/lang/String;)V

    .line 74
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 75
    nop

    .line 82
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Ljava/lang/String;
    return v1

    nop

    :pswitch_data_32
    .packed-switch 0x1
        :pswitch_1e
    .end packed-switch
.end method
