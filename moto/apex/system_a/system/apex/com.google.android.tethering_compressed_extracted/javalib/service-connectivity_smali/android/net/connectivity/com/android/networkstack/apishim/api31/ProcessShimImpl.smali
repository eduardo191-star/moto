.class public Landroid/net/connectivity/com/android/networkstack/apishim/api31/ProcessShimImpl;
.super Ljava/lang/Object;
.source "ProcessShimImpl.java"

# interfaces
.implements Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static newInstance()Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;
    .registers 1

    .line 32
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-nez v0, :cond_b

    .line 33
    invoke-static {}, Landroid/net/connectivity/com/android/networkstack/apishim/api29/ProcessShimImpl;->newInstance()Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    move-result-object v0

    return-object v0

    .line 35
    :cond_b
    new-instance v0, Landroid/net/connectivity/com/android/networkstack/apishim/api31/ProcessShimImpl;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/networkstack/apishim/api31/ProcessShimImpl;-><init>()V

    return-object v0
.end method
