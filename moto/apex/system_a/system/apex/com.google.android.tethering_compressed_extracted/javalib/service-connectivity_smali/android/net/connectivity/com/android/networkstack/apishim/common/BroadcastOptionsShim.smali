.class public interface abstract Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;
.super Ljava/lang/Object;
.source "BroadcastOptionsShim.java"


# virtual methods
.method public setDeferralPolicy(I)Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;
    .registers 2

    .line 43
    new-instance p0, Landroid/net/connectivity/com/android/networkstack/apishim/common/UnsupportedApiLevelException;

    const-string p1, "Only supported starting from API 34"

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/networkstack/apishim/common/UnsupportedApiLevelException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setDeliveryGroupMatchingKey(Ljava/lang/String;Ljava/lang/String;)Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;
    .registers 3

    .line 37
    new-instance p0, Landroid/net/connectivity/com/android/networkstack/apishim/common/UnsupportedApiLevelException;

    const-string p1, "Only supported starting from API 34"

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/networkstack/apishim/common/UnsupportedApiLevelException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setDeliveryGroupPolicy(I)Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;
    .registers 2

    .line 31
    new-instance p0, Landroid/net/connectivity/com/android/networkstack/apishim/common/UnsupportedApiLevelException;

    const-string p1, "Only supported starting from API 34"

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/networkstack/apishim/common/UnsupportedApiLevelException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public abstract toBundle()Landroid/os/Bundle;
.end method
