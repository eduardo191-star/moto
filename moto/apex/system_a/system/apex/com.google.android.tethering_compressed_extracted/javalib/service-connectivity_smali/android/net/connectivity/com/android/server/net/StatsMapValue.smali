.class public Landroid/net/connectivity/com/android/server/net/StatsMapValue;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StatsMapValue.java"


# instance fields
.field public final rxBytes:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U63:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final rxPackets:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U63:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final txBytes:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U63:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final txPackets:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U63:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(JJJJ)V
    .registers 9

    .line 40
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 41
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/net/StatsMapValue;->rxPackets:J

    .line 42
    iput-wide p3, p0, Landroid/net/connectivity/com/android/server/net/StatsMapValue;->rxBytes:J

    .line 43
    iput-wide p5, p0, Landroid/net/connectivity/com/android/server/net/StatsMapValue;->txPackets:J

    .line 44
    iput-wide p7, p0, Landroid/net/connectivity/com/android/server/net/StatsMapValue;->txBytes:J

    return-void
.end method
