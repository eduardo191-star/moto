.class public interface abstract Landroid/health/connect/aidl/IGetHealthConnectOnboardingStateCallback;
.super Ljava/lang/Object;
.source "IGetHealthConnectOnboardingStateCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/aidl/IGetHealthConnectOnboardingStateCallback$Stub;,
        Landroid/health/connect/aidl/IGetHealthConnectOnboardingStateCallback$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.health.connect.aidl.IGetHealthConnectOnboardingStateCallback"


# virtual methods
.method public abstract blacklist onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onResult(Landroid/health/connect/HealthConnectOnboardingState;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
