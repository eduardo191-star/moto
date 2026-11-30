.class public abstract Landroid/app/sdksandbox/ISdkToServiceCallback$Stub;
.super Landroid/os/Binder;
.source "ISdkToServiceCallback.java"

# interfaces
.implements Landroid/app/sdksandbox/ISdkToServiceCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/sdksandbox/ISdkToServiceCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 44
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 45
    const-string v0, "android.app.sdksandbox.ISdkToServiceCallback"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1a

    const/4 v0, 0x3

    if-eq p0, v0, :cond_17

    const/4 v0, 0x4

    if-eq p0, v0, :cond_14

    const/4 v0, 0x5

    if-eq p0, v0, :cond_11

    const/4 p0, 0x0

    return-object p0

    .line 89
    :cond_11
    const-string p0, "logSandboxActivityApiLatencyFromSandbox"

    return-object p0

    .line 85
    :cond_14
    const-string p0, "logLatenciesFromSandbox"

    return-object p0

    .line 81
    :cond_17
    const-string p0, "loadSdk"

    return-object p0

    .line 77
    :cond_1a
    const-string p0, "getSandboxedSdks"

    return-object p0

    .line 73
    :cond_1d
    const-string p0, "getAppOwnedSdkSandboxInterfaces"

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
    const/4 p0, 0x4

    return p0
.end method

.method public getTransactionName(I)Ljava/lang/String;
    .registers 2

    .line 100
    invoke-static {p1}, Landroid/app/sdksandbox/ISdkToServiceCallback$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 13

    .line 105
    const-string v0, "android.app.sdksandbox.ISdkToServiceCallback"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 106
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 109
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_16
    if-eq p1, v1, :cond_93

    const/4 v0, 0x2

    if-eq p1, v0, :cond_78

    const/4 v0, 0x3

    if-eq p1, v0, :cond_4b

    const/4 v0, 0x4

    if-eq p1, v0, :cond_3c

    const/4 v0, 0x5

    if-eq p1, v0, :cond_29

    .line 175
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 164
    :cond_29
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 166
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p3

    .line 168
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 169
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 170
    invoke-interface {p0, p1, p3, p4}, Landroid/app/sdksandbox/ISdkToServiceCallback;->logSandboxActivityApiLatencyFromSandbox(III)V

    goto :goto_a5

    .line 156
    :cond_3c
    sget-object p1, Landroid/app/sdksandbox/SandboxLatencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/sdksandbox/SandboxLatencyInfo;

    .line 157
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 158
    invoke-interface {p0, p1}, Landroid/app/sdksandbox/ISdkToServiceCallback;->logLatenciesFromSandbox(Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    goto :goto_a5

    .line 139
    :cond_4b
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 141
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 143
    sget-object p1, Landroid/app/sdksandbox/SandboxLatencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Landroid/app/sdksandbox/SandboxLatencyInfo;

    .line 145
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    move-object v6, p1

    check-cast v6, Landroid/os/Bundle;

    .line 147
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Landroid/app/sdksandbox/ILoadSdkCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/sdksandbox/ILoadSdkCallback;

    move-result-object v7

    .line 148
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    move-object v2, p0

    .line 149
    invoke-interface/range {v2 .. v7}, Landroid/app/sdksandbox/ISdkToServiceCallback;->loadSdk(Ljava/lang/String;Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/ILoadSdkCallback;)V

    .line 150
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_a5

    :cond_78
    move-object v2, p0

    .line 127
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0

    .line 129
    sget-object p1, Landroid/app/sdksandbox/SandboxLatencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/sdksandbox/SandboxLatencyInfo;

    .line 130
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 131
    invoke-interface {v2, p0, p1}, Landroid/app/sdksandbox/ISdkToServiceCallback;->getSandboxedSdks(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)Ljava/util/List;

    move-result-object p0

    .line 132
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 133
    invoke-static {p3, p0, v1}, Landroid/app/sdksandbox/ISdkToServiceCallback$_Parcel;->-$$Nest$smwriteTypedList(Landroid/os/Parcel;Ljava/util/List;I)V

    goto :goto_a5

    :cond_93
    move-object v2, p0

    .line 117
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0

    .line 118
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 119
    invoke-interface {v2, p0}, Landroid/app/sdksandbox/ISdkToServiceCallback;->getAppOwnedSdkSandboxInterfaces(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 120
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 121
    invoke-static {p3, p0, v1}, Landroid/app/sdksandbox/ISdkToServiceCallback$_Parcel;->-$$Nest$smwriteTypedList(Landroid/os/Parcel;Ljava/util/List;I)V

    :goto_a5
    return v1
.end method
