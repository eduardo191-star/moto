.class public Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$Dependencies;
.super Ljava/lang/Object;
.source "IpSecPacketLossDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 279
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getPacketLossCalculator()Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculator;
    .registers 1

    .line 281
    new-instance p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculator;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculator;-><init>()V

    return-object p0
.end method
