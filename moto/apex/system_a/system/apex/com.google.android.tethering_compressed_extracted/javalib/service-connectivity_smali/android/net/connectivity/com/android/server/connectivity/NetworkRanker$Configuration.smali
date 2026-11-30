.class public final Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Configuration;
.super Ljava/lang/Object;
.source "NetworkRanker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Configuration"
.end annotation


# instance fields
.field private final mActivelyPreferBadWifi:Z


# direct methods
.method public constructor <init>(Z)V
    .registers 2

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Configuration;->mActivelyPreferBadWifi:Z

    return-void
.end method


# virtual methods
.method public activelyPreferBadWifi()Z
    .registers 1

    .line 73
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Configuration;->mActivelyPreferBadWifi:Z

    return p0
.end method
