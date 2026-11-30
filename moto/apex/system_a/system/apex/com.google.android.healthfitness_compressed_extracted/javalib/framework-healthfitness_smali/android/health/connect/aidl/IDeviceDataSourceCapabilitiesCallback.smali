.class public interface abstract Landroid/health/connect/aidl/IDeviceDataSourceCapabilitiesCallback;
.super Ljava/lang/Object;
.source "IDeviceDataSourceCapabilitiesCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/aidl/IDeviceDataSourceCapabilitiesCallback$Stub;,
        Landroid/health/connect/aidl/IDeviceDataSourceCapabilitiesCallback$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.health.connect.aidl.IDeviceDataSourceCapabilitiesCallback"


# virtual methods
.method public abstract blacklist onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onResult(Landroid/health/connect/aidl/DeviceDataSourceCapabilities;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
