.class public abstract Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance$Stub;
.super Landroid/os/Binder;
.source "IVirtualizationMaintenance.java"

# interfaces
.implements Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_appRemoved:I = 0x1

.field static final TRANSACTION_performReconciliation:I = 0x3

.field static final TRANSACTION_userRemoved:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 50
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 51
    const-string v0, "android.system.virtualizationmaintenance.IVirtualizationMaintenance"

    invoke-virtual {p0, p0, v0}, Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 52
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 59
    if-nez p0, :cond_4

    .line 60
    const/4 v0, 0x0

    return-object v0

    .line 62
    :cond_4
    const-string v0, "android.system.virtualizationmaintenance.IVirtualizationMaintenance"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 63
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;

    if-eqz v1, :cond_14

    .line 64
    move-object v1, v0

    check-cast v1, Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;

    return-object v1

    .line 66
    :cond_14
    new-instance v1, Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 70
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

    .line 74
    const-string v0, "android.system.virtualizationmaintenance.IVirtualizationMaintenance"

    .line 75
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 76
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 78
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 79
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 80
    return v1

    .line 82
    :cond_16
    packed-switch p1, :pswitch_data_52

    .line 115
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 107
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback;

    move-result-object v2

    .line 108
    .local v2, "_arg0":Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 109
    invoke-virtual {p0, v2}, Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance$Stub;->performReconciliation(Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback;)V

    .line 110
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 111
    goto :goto_50

    .line 98
    .end local v2    # "_arg0":Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback;
    :pswitch_30
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 99
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 100
    invoke-virtual {p0, v2}, Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance$Stub;->userRemoved(I)V

    .line 101
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 102
    goto :goto_50

    .line 87
    .end local v2    # "_arg0":I
    :pswitch_3e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 89
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 90
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 91
    invoke-virtual {p0, v2, v3}, Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance$Stub;->appRemoved(II)V

    .line 92
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 93
    nop

    .line 118
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":I
    :goto_50
    return v1

    nop

    :pswitch_data_52
    .packed-switch 0x1
        :pswitch_3e
        :pswitch_30
        :pswitch_1e
    .end packed-switch
.end method
