.class public Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl;
.super Landroid/net/connectivity/com/android/networkstack/apishim/api31/TelephonyManagerShimImpl;
.source "TelephonyManagerShimImpl.java"


# instance fields
.field private mListenerMap:Ljava/util/HashMap;


# direct methods
.method protected constructor <init>(Landroid/telephony/TelephonyManager;)V
    .registers 2

    .line 46
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/networkstack/apishim/api31/TelephonyManagerShimImpl;-><init>(Landroid/telephony/TelephonyManager;)V

    .line 43
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl;->mListenerMap:Ljava/util/HashMap;

    return-void
.end method

.method public static newInstance(Landroid/telephony/TelephonyManager;)Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;
    .registers 2

    .line 52
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_b

    .line 53
    invoke-static {p0}, Landroid/net/connectivity/com/android/networkstack/apishim/api31/TelephonyManagerShimImpl;->newInstance(Landroid/telephony/TelephonyManager;)Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;

    move-result-object p0

    return-object p0

    .line 55
    :cond_b
    new-instance v0, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl;-><init>(Landroid/telephony/TelephonyManager;)V

    return-object v0
.end method


# virtual methods
.method public addCarrierPrivilegesListener(ILjava/util/concurrent/Executor;Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;)V
    .registers 6

    .line 64
    new-instance v0, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl$1;

    invoke-direct {v0, p0, p3}, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl$1;-><init>(Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl;Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;)V

    .line 83
    iget-object v1, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api29/TelephonyManagerShimImpl;->mTm:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1, p1, p2, v0}, Landroid/telephony/TelephonyManager;->registerCarrierPrivilegesCallback(ILjava/util/concurrent/Executor;Landroid/telephony/TelephonyManager$CarrierPrivilegesCallback;)V

    .line 85
    iget-object p0, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl;->mListenerMap:Ljava/util/HashMap;

    invoke-virtual {p0, p3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public getCarrierServicePackageNameForLogicalSlot(I)Ljava/lang/String;
    .registers 2

    .line 99
    iget-object p0, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api29/TelephonyManagerShimImpl;->mTm:Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, p1}, Landroid/telephony/TelephonyManager;->getCarrierServicePackageNameForLogicalSlot(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public removeCarrierPrivilegesListener(Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;)V
    .registers 4

    .line 92
    iget-object v0, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api29/TelephonyManagerShimImpl;->mTm:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl;->mListenerMap:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager$CarrierPrivilegesCallback;

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->unregisterCarrierPrivilegesCallback(Landroid/telephony/TelephonyManager$CarrierPrivilegesCallback;)V

    .line 93
    iget-object p0, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl;->mListenerMap:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
