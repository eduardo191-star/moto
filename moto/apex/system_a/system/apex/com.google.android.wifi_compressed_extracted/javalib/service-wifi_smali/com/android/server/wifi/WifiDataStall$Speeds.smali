.class public Lcom/android/server/wifi/WifiDataStall$Speeds;
.super Ljava/lang/Object;
.source "WifiDataStall.java"


# instance fields
.field public DownstreamKbps:I

.field public UpstreamKbps:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 313
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 314
    iput v0, p0, Lcom/android/server/wifi/WifiDataStall$Speeds;->DownstreamKbps:I

    .line 315
    iput v0, p0, Lcom/android/server/wifi/WifiDataStall$Speeds;->UpstreamKbps:I

    return-void
.end method
