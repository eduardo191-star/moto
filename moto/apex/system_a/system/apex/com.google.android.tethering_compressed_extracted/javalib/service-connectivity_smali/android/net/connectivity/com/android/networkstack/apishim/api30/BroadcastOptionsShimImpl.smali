.class public Landroid/net/connectivity/com/android/networkstack/apishim/api30/BroadcastOptionsShimImpl;
.super Ljava/lang/Object;
.source "BroadcastOptionsShimImpl.java"

# interfaces
.implements Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;


# instance fields
.field protected final mOptions:Landroid/app/BroadcastOptions;


# direct methods
.method protected constructor <init>(Landroid/app/BroadcastOptions;)V
    .registers 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api30/BroadcastOptionsShimImpl;->mOptions:Landroid/app/BroadcastOptions;

    return-void
.end method

.method public static newInstance(Landroid/app/BroadcastOptions;)Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;
    .registers 2

    .line 43
    new-instance v0, Landroid/net/connectivity/com/android/networkstack/apishim/api30/BroadcastOptionsShimImpl;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/networkstack/apishim/api30/BroadcastOptionsShimImpl;-><init>(Landroid/app/BroadcastOptions;)V

    return-object v0
.end method


# virtual methods
.method public toBundle()Landroid/os/Bundle;
    .registers 1

    .line 50
    iget-object p0, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api30/BroadcastOptionsShimImpl;->mOptions:Landroid/app/BroadcastOptions;

    invoke-virtual {p0}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method
