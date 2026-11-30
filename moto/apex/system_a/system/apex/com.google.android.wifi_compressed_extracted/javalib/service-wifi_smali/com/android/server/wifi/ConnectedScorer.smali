.class public abstract Lcom/android/server/wifi/ConnectedScorer;
.super Ljava/lang/Object;
.source "ConnectedScorer.java"


# instance fields
.field public mDefaultRssiStandardDeviation:D


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    .line 50
    iput-wide v0, p0, Lcom/android/server/wifi/ConnectedScorer;->mDefaultRssiStandardDeviation:D

    return-void
.end method
