.class Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback$Stub$Proxy;
.super Ljava/lang/Object;
.source "ISdkSandboxManagerToSdkSandboxCallback.java"

# interfaces
.implements Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iput-object p1, p0, Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 120
    iget-object p0, p0, Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object p0
.end method

.method public onSurfacePackageRequested(Landroid/os/IBinder;IIILandroid/os/Bundle;Landroid/app/sdksandbox/SandboxLatencyInfo;Lcom/android/sdksandbox/IRequestSurfacePackageFromSdkCallback;)V
    .registers 10

    .line 128
    invoke-virtual {p0}, Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 130
    :try_start_8
    const-string v1, "com.android.sdksandbox.ISdkSandboxManagerToSdkSandboxCallback"

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 131
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 132
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 133
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 134
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p1, 0x0

    .line 135
    invoke-virtual {v0, p5, p1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 136
    invoke-virtual {v0, p6, p1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 137
    invoke-virtual {v0, p7}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 138
    iget-object p0, p0, Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 p1, 0x0

    const/4 p2, 0x1

    invoke-interface {p0, p2, v0, p1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_2a
    .catchall {:try_start_8 .. :try_end_2a} :catchall_2e

    .line 141
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2e
    move-exception p0

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 142
    throw p0
.end method
