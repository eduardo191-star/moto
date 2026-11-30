.class public Lcom/mediatek/internal/telephony/MtkCallManager;
.super Lcom/android/internal/telephony/CallManager;
.source "MtkCallManager.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 51
    invoke-direct {p0}, Lcom/android/internal/telephony/CallManager;-><init>()V

    return-void
.end method


# virtual methods
.method protected blacklist onSetIncomingRejected(Z)Z
    .registers 3
    .param p1, "incomingRejected"    # Z

    .line 62
    const/4 v0, 0x1

    return v0
.end method
