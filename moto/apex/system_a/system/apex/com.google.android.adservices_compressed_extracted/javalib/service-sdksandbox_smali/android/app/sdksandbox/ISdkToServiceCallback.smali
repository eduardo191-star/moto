.class public interface abstract Landroid/app/sdksandbox/ISdkToServiceCallback;
.super Ljava/lang/Object;
.source "ISdkToServiceCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/sdksandbox/ISdkToServiceCallback$_Parcel;,
        Landroid/app/sdksandbox/ISdkToServiceCallback$Stub;
    }
.end annotation


# virtual methods
.method public abstract getAppOwnedSdkSandboxInterfaces(Ljava/lang/String;)Ljava/util/List;
.end method

.method public abstract getSandboxedSdks(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)Ljava/util/List;
.end method

.method public abstract loadSdk(Ljava/lang/String;Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/ILoadSdkCallback;)V
.end method

.method public abstract logLatenciesFromSandbox(Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method

.method public abstract logSandboxActivityApiLatencyFromSandbox(III)V
.end method
