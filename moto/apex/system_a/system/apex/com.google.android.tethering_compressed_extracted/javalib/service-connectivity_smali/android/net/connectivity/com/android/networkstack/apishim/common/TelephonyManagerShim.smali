.class public interface abstract Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;
.super Ljava/lang/Object;
.source "TelephonyManagerShim.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;
    }
.end annotation


# virtual methods
.method public addCarrierPrivilegesListener(ILjava/util/concurrent/Executor;Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;)V
    .registers 4

    .line 54
    new-instance p0, Landroid/net/connectivity/com/android/networkstack/apishim/common/UnsupportedApiLevelException;

    const-string p1, "Only supported starting from API 33"

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/networkstack/apishim/common/UnsupportedApiLevelException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getCarrierServicePackageNameForLogicalSlot(I)Ljava/lang/String;
    .registers 2

    .line 68
    new-instance p0, Landroid/net/connectivity/com/android/networkstack/apishim/common/UnsupportedApiLevelException;

    const-string p1, "Only supported starting from API 33"

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/networkstack/apishim/common/UnsupportedApiLevelException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public removeCarrierPrivilegesListener(Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;)V
    .registers 2

    .line 61
    new-instance p0, Landroid/net/connectivity/com/android/networkstack/apishim/common/UnsupportedApiLevelException;

    const-string p1, "Only supported starting from API 33"

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/networkstack/apishim/common/UnsupportedApiLevelException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
