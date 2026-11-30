.class public Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;
.super Ljava/lang/Object;
.source "WifiNative.java"


# instance fields
.field public bootstrapId:I

.field public listenChannel:I

.field public uri:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 3469
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3468
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;->uri:Ljava/lang/String;

    const/4 v0, -0x1

    .line 3470
    iput v0, p0, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;->bootstrapId:I

    .line 3471
    iput v0, p0, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;->listenChannel:I

    return-void
.end method
