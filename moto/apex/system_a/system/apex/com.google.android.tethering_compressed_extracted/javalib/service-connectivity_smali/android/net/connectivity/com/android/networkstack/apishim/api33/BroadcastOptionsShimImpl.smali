.class public Landroid/net/connectivity/com/android/networkstack/apishim/api33/BroadcastOptionsShimImpl;
.super Landroid/net/connectivity/com/android/networkstack/apishim/api30/BroadcastOptionsShimImpl;
.source "BroadcastOptionsShimImpl.java"


# direct methods
.method protected constructor <init>(Landroid/app/BroadcastOptions;)V
    .registers 2

    .line 36
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/networkstack/apishim/api30/BroadcastOptionsShimImpl;-><init>(Landroid/app/BroadcastOptions;)V

    return-void
.end method

.method public static newInstance(Landroid/app/BroadcastOptions;)Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;
    .registers 2

    .line 44
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_b

    .line 45
    invoke-static {p0}, Landroid/net/connectivity/com/android/networkstack/apishim/api30/BroadcastOptionsShimImpl;->newInstance(Landroid/app/BroadcastOptions;)Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;

    move-result-object p0

    return-object p0

    .line 48
    :cond_b
    new-instance v0, Landroid/net/connectivity/com/android/networkstack/apishim/api33/BroadcastOptionsShimImpl;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/networkstack/apishim/api33/BroadcastOptionsShimImpl;-><init>(Landroid/app/BroadcastOptions;)V

    return-object v0
.end method
