.class public Landroid/net/connectivity/com/android/networkstack/apishim/api31/TelephonyManagerShimImpl;
.super Landroid/net/connectivity/com/android/networkstack/apishim/api29/TelephonyManagerShimImpl;
.source "TelephonyManagerShimImpl.java"


# direct methods
.method protected constructor <init>(Landroid/telephony/TelephonyManager;)V
    .registers 2

    .line 35
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/networkstack/apishim/api29/TelephonyManagerShimImpl;-><init>(Landroid/telephony/TelephonyManager;)V

    return-void
.end method

.method public static newInstance(Landroid/telephony/TelephonyManager;)Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;
    .registers 2

    .line 41
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-nez v0, :cond_b

    .line 42
    invoke-static {p0}, Landroid/net/connectivity/com/android/networkstack/apishim/api29/TelephonyManagerShimImpl;->newInstance(Landroid/telephony/TelephonyManager;)Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;

    move-result-object p0

    return-object p0

    .line 44
    :cond_b
    new-instance v0, Landroid/net/connectivity/com/android/networkstack/apishim/api31/TelephonyManagerShimImpl;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/networkstack/apishim/api31/TelephonyManagerShimImpl;-><init>(Landroid/telephony/TelephonyManager;)V

    return-object v0
.end method
