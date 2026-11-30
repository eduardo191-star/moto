.class public Landroid/net/connectivity/com/android/networkstack/apishim/api29/TelephonyManagerShimImpl;
.super Ljava/lang/Object;
.source "TelephonyManagerShimImpl.java"

# interfaces
.implements Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;


# instance fields
.field protected final mTm:Landroid/telephony/TelephonyManager;


# direct methods
.method protected constructor <init>(Landroid/telephony/TelephonyManager;)V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Landroid/net/connectivity/com/android/networkstack/apishim/api29/TelephonyManagerShimImpl;->mTm:Landroid/telephony/TelephonyManager;

    return-void
.end method

.method public static newInstance(Landroid/telephony/TelephonyManager;)Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;
    .registers 2

    .line 39
    new-instance v0, Landroid/net/connectivity/com/android/networkstack/apishim/api29/TelephonyManagerShimImpl;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/networkstack/apishim/api29/TelephonyManagerShimImpl;-><init>(Landroid/telephony/TelephonyManager;)V

    return-object v0
.end method
