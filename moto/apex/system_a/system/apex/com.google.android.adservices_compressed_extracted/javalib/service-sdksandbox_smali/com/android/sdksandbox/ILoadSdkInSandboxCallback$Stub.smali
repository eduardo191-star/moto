.class public abstract Lcom/android/sdksandbox/ILoadSdkInSandboxCallback$Stub;
.super Landroid/os/Binder;
.source "ILoadSdkInSandboxCallback.java"

# interfaces
.implements Lcom/android/sdksandbox/ILoadSdkInSandboxCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/ILoadSdkInSandboxCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 34
    const-string v0, "com.android.sdksandbox.ILoadSdkInSandboxCallback"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_b

    const/4 v0, 0x2

    if-eq p0, v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 66
    :cond_8
    const-string p0, "onLoadSdkError"

    return-object p0

    .line 62
    :cond_b
    const-string p0, "onLoadSdkSuccess"

    return-object p0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public getMaxTransactionId()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getTransactionName(I)Ljava/lang/String;
    .registers 2

    .line 77
    invoke-static {p1}, Lcom/android/sdksandbox/ILoadSdkInSandboxCallback$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8

    .line 82
    const-string v0, "com.android.sdksandbox.ILoadSdkInSandboxCallback"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 83
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 86
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_16
    if-eq p1, v1, :cond_37

    const/4 v0, 0x2

    if-eq p1, v0, :cond_20

    .line 115
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 106
    :cond_20
    sget-object p1, Landroid/app/sdksandbox/LoadSdkException;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/sdksandbox/LoadSdkException;

    .line 108
    sget-object p3, Landroid/app/sdksandbox/SandboxLatencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/app/sdksandbox/SandboxLatencyInfo;

    .line 109
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 110
    invoke-interface {p0, p1, p3}, Lcom/android/sdksandbox/ILoadSdkInSandboxCallback;->onLoadSdkError(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    goto :goto_55

    .line 94
    :cond_37
    sget-object p1, Landroid/app/sdksandbox/SandboxedSdk;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/sdksandbox/SandboxedSdk;

    .line 96
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p3

    invoke-static {p3}, Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback;

    move-result-object p3

    .line 98
    sget-object p4, Landroid/app/sdksandbox/SandboxLatencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/app/sdksandbox/SandboxLatencyInfo;

    .line 99
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 100
    invoke-interface {p0, p1, p3, p4}, Lcom/android/sdksandbox/ILoadSdkInSandboxCallback;->onLoadSdkSuccess(Landroid/app/sdksandbox/SandboxedSdk;Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    :goto_55
    return v1
.end method
