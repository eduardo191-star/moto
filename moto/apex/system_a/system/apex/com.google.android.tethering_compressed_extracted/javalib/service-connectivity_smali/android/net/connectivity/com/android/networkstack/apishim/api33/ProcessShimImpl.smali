.class public Landroid/net/connectivity/com/android/networkstack/apishim/api33/ProcessShimImpl;
.super Ljava/lang/Object;
.source "ProcessShimImpl.java"

# interfaces
.implements Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static newInstance()Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;
    .registers 1

    .line 33
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_b

    .line 34
    invoke-static {}, Landroid/net/connectivity/com/android/networkstack/apishim/api31/ProcessShimImpl;->newInstance()Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    move-result-object v0

    return-object v0

    .line 36
    :cond_b
    new-instance v0, Landroid/net/connectivity/com/android/networkstack/apishim/api33/ProcessShimImpl;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/networkstack/apishim/api33/ProcessShimImpl;-><init>()V

    return-object v0
.end method


# virtual methods
.method public toSdkSandboxUid(I)I
    .registers 2

    .line 45
    invoke-static {p1}, Landroid/os/Process;->toSdkSandboxUid(I)I

    move-result p0

    return p0
.end method
