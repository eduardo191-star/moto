.class public Landroid/net/connectivity/com/android/networkstack/apishim/api29/ProcessShimImpl;
.super Ljava/lang/Object;
.source "ProcessShimImpl.java"

# interfaces
.implements Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static newInstance()Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;
    .registers 1

    .line 31
    new-instance v0, Landroid/net/connectivity/com/android/networkstack/apishim/api29/ProcessShimImpl;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/networkstack/apishim/api29/ProcessShimImpl;-><init>()V

    return-object v0
.end method
