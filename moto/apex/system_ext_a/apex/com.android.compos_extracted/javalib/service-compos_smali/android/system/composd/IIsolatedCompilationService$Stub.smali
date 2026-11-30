.class public abstract Landroid/system/composd/IIsolatedCompilationService$Stub;
.super Landroid/os/Binder;
.source "IIsolatedCompilationService.java"

# interfaces
.implements Landroid/system/composd/IIsolatedCompilationService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/system/composd/IIsolatedCompilationService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/system/composd/IIsolatedCompilationService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_startStagedApexCompile:I = 0x1

.field static final TRANSACTION_startTestCompile:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 50
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 51
    const-string v0, "android.system.composd.IIsolatedCompilationService"

    invoke-virtual {p0, p0, v0}, Landroid/system/composd/IIsolatedCompilationService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 52
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/system/composd/IIsolatedCompilationService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 59
    if-nez p0, :cond_4

    .line 60
    const/4 v0, 0x0

    return-object v0

    .line 62
    :cond_4
    const-string v0, "android.system.composd.IIsolatedCompilationService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 63
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/system/composd/IIsolatedCompilationService;

    if-eqz v1, :cond_14

    .line 64
    move-object v1, v0

    check-cast v1, Landroid/system/composd/IIsolatedCompilationService;

    return-object v1

    .line 66
    :cond_14
    new-instance v1, Landroid/system/composd/IIsolatedCompilationService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/system/composd/IIsolatedCompilationService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 70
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

    .line 74
    const-string v0, "android.system.composd.IIsolatedCompilationService"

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
    packed-switch p1, :pswitch_data_50

    .line 108
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 97
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v2

    .line 99
    .local v2, "_arg0":B
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/system/composd/ICompilationTaskCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/system/composd/ICompilationTaskCallback;

    move-result-object v3

    .line 100
    .local v3, "_arg1":Landroid/system/composd/ICompilationTaskCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 101
    invoke-virtual {p0, v2, v3}, Landroid/system/composd/IIsolatedCompilationService$Stub;->startTestCompile(BLandroid/system/composd/ICompilationTaskCallback;)Landroid/system/composd/ICompilationTask;

    move-result-object v4

    .line 102
    .local v4, "_result":Landroid/system/composd/ICompilationTask;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 103
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 104
    goto :goto_4e

    .line 87
    .end local v2    # "_arg0":B
    .end local v3    # "_arg1":Landroid/system/composd/ICompilationTaskCallback;
    .end local v4    # "_result":Landroid/system/composd/ICompilationTask;
    :pswitch_38
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/system/composd/ICompilationTaskCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/system/composd/ICompilationTaskCallback;

    move-result-object v2

    .line 88
    .local v2, "_arg0":Landroid/system/composd/ICompilationTaskCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 89
    invoke-virtual {p0, v2}, Landroid/system/composd/IIsolatedCompilationService$Stub;->startStagedApexCompile(Landroid/system/composd/ICompilationTaskCallback;)Landroid/system/composd/ICompilationTask;

    move-result-object v3

    .line 90
    .local v3, "_result":Landroid/system/composd/ICompilationTask;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 91
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 92
    nop

    .line 111
    .end local v2    # "_arg0":Landroid/system/composd/ICompilationTaskCallback;
    .end local v3    # "_result":Landroid/system/composd/ICompilationTask;
    :goto_4e
    return v1

    nop

    :pswitch_data_50
    .packed-switch 0x1
        :pswitch_38
        :pswitch_1e
    .end packed-switch
.end method
