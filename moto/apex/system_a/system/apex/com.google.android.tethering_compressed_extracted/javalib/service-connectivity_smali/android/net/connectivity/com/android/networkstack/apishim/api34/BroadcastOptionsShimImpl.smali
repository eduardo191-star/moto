.class public Landroid/net/connectivity/com/android/networkstack/apishim/api34/BroadcastOptionsShimImpl;
.super Landroid/net/connectivity/com/android/networkstack/apishim/api33/BroadcastOptionsShimImpl;
.source "BroadcastOptionsShimImpl.java"


# direct methods
.method protected constructor <init>(Landroid/app/BroadcastOptions;)V
    .registers 2

    .line 37
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/networkstack/apishim/api33/BroadcastOptionsShimImpl;-><init>(Landroid/app/BroadcastOptions;)V

    return-void
.end method

.method public static newInstance(Landroid/app/BroadcastOptions;)Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;
    .registers 2

    .line 43
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-nez v0, :cond_b

    .line 44
    invoke-static {p0}, Landroid/net/connectivity/com/android/networkstack/apishim/api33/BroadcastOptionsShimImpl;->newInstance(Landroid/app/BroadcastOptions;)Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;

    move-result-object p0

    return-object p0

    .line 47
    :cond_b
    new-instance v0, Landroid/net/connectivity/com/android/networkstack/apishim/api34/BroadcastOptionsShimImpl;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/networkstack/apishim/api34/BroadcastOptionsShimImpl;-><init>(Landroid/app/BroadcastOptions;)V

    return-object v0
.end method


# virtual methods
.method public setDeferralPolicy(I)Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;
    .registers 3

    .line 70
    iget-object v0, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api30/BroadcastOptionsShimImpl;->mOptions:Landroid/app/BroadcastOptions;

    invoke-virtual {v0, p1}, Landroid/app/BroadcastOptions;->setDeferralPolicy(I)Landroid/app/BroadcastOptions;

    return-object p0
.end method

.method public setDeliveryGroupMatchingKey(Ljava/lang/String;Ljava/lang/String;)Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;
    .registers 4

    .line 62
    iget-object v0, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api30/BroadcastOptionsShimImpl;->mOptions:Landroid/app/BroadcastOptions;

    invoke-virtual {v0, p1, p2}, Landroid/app/BroadcastOptions;->setDeliveryGroupMatchingKey(Ljava/lang/String;Ljava/lang/String;)Landroid/app/BroadcastOptions;

    return-object p0
.end method

.method public setDeliveryGroupPolicy(I)Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;
    .registers 3

    .line 54
    iget-object v0, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api30/BroadcastOptionsShimImpl;->mOptions:Landroid/app/BroadcastOptions;

    invoke-virtual {v0, p1}, Landroid/app/BroadcastOptions;->setDeliveryGroupPolicy(I)Landroid/app/BroadcastOptions;

    return-object p0
.end method
