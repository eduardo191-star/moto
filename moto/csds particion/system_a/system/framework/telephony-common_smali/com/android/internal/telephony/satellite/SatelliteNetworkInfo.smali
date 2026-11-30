.class public Lcom/android/internal/telephony/satellite/SatelliteNetworkInfo;
.super Ljava/lang/Object;
.source "SatelliteNetworkInfo.java"


# instance fields
.field public blacklist mDataPlanType:Ljava/lang/String;

.field public blacklist mPlmn:Ljava/lang/String;


# direct methods
.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteNetworkInfo;->mPlmn:Ljava/lang/String;

    .line 34
    iput-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteNetworkInfo;->mDataPlanType:Ljava/lang/String;

    return-void
.end method
