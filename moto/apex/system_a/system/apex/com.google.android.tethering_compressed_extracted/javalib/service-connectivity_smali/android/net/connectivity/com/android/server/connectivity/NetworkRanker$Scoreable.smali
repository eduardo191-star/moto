.class public interface abstract Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;
.super Ljava/lang/Object;
.source "NetworkRanker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Scoreable"
.end annotation


# virtual methods
.method public abstract getCapsNoCopy()Landroid/net/NetworkCapabilities;
.end method

.method public abstract getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;
.end method
