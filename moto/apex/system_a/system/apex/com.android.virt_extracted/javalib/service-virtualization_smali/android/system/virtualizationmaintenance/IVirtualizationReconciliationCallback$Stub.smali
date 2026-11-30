.class public abstract Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback$Stub;
.super Landroid/os/Binder;
.source "IVirtualizationReconciliationCallback.java"

# interfaces
.implements Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_doAppsExist:I = 0x2

.field static final TRANSACTION_doUsersExist:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 44
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 45
    const-string v0, "android.system.virtualizationmaintenance.IVirtualizationReconciliationCallback"

    invoke-virtual {p0, p0, v0}, Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 46
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 53
    if-nez p0, :cond_4

    .line 54
    const/4 v0, 0x0

    return-object v0

    .line 56
    :cond_4
    const-string v0, "android.system.virtualizationmaintenance.IVirtualizationReconciliationCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 57
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback;

    if-eqz v1, :cond_14

    .line 58
    move-object v1, v0

    check-cast v1, Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback;

    return-object v1

    .line 60
    :cond_14
    new-instance v1, Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 64
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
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

    .line 68
    const-string v0, "android.system.virtualizationmaintenance.IVirtualizationReconciliationCallback"

    .line 69
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 70
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 72
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 73
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 74
    return v1

    .line 76
    :cond_16
    packed-switch p1, :pswitch_data_48

    .line 102
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 91
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 93
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 94
    .local v3, "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 95
    invoke-virtual {p0, v2, v3}, Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback$Stub;->doAppsExist(I[I)[Z

    move-result-object v4

    .line 96
    .local v4, "_result":[Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 97
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeBooleanArray([Z)V

    .line 98
    goto :goto_46

    .line 81
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":[I
    .end local v4    # "_result":[Z
    :pswitch_34
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    .line 82
    .local v2, "_arg0":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 83
    invoke-virtual {p0, v2}, Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback$Stub;->doUsersExist([I)[Z

    move-result-object v3

    .line 84
    .local v3, "_result":[Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 85
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBooleanArray([Z)V

    .line 86
    nop

    .line 105
    .end local v2    # "_arg0":[I
    .end local v3    # "_result":[Z
    :goto_46
    return v1

    nop

    :pswitch_data_48
    .packed-switch 0x1
        :pswitch_34
        :pswitch_1e
    .end packed-switch
.end method
