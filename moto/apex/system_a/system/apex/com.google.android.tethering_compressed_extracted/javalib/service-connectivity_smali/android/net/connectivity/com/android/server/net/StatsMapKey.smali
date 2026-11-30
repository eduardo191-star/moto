.class public Landroid/net/connectivity/com/android/server/net/StatsMapKey;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StatsMapKey.java"


# instance fields
.field public final counterSet:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final ifaceIndex:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final tag:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final uid:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(IJJI)V
    .registers 7

    .line 40
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 41
    iput p1, p0, Landroid/net/connectivity/com/android/server/net/StatsMapKey;->uid:I

    .line 42
    iput-wide p2, p0, Landroid/net/connectivity/com/android/server/net/StatsMapKey;->tag:J

    .line 43
    iput-wide p4, p0, Landroid/net/connectivity/com/android/server/net/StatsMapKey;->counterSet:J

    .line 44
    iput p6, p0, Landroid/net/connectivity/com/android/server/net/StatsMapKey;->ifaceIndex:I

    return-void
.end method
