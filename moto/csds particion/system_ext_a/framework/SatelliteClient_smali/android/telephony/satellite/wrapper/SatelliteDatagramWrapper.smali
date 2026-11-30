.class public final Landroid/telephony/satellite/wrapper/SatelliteDatagramWrapper;
.super Ljava/lang/Object;
.source "SatelliteDatagramWrapper.java"


# instance fields
.field private final mData:[B


# direct methods
.method public constructor <init>([B)V
    .registers 2
    .param p1, "data"    # [B

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Landroid/telephony/satellite/wrapper/SatelliteDatagramWrapper;->mData:[B

    .line 28
    return-void
.end method


# virtual methods
.method public getSatelliteDatagram()[B
    .registers 2

    .line 32
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteDatagramWrapper;->mData:[B

    return-object v0
.end method
