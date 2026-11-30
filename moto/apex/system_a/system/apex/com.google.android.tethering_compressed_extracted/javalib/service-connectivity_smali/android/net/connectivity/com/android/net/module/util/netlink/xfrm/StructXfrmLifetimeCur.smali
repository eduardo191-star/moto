.class public Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructXfrmLifetimeCur.java"


# static fields
.field public static final STRUCT_SIZE:I = 0x20


# instance fields
.field public final addTime:Ljava/math/BigInteger;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final bytes:Ljava/math/BigInteger;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final packets:Ljava/math/BigInteger;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final useTime:Ljava/math/BigInteger;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;)V
    .registers 5

    .line 60
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 61
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;->bytes:Ljava/math/BigInteger;

    .line 62
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;->packets:Ljava/math/BigInteger;

    .line 63
    iput-object p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;->addTime:Ljava/math/BigInteger;

    .line 64
    iput-object p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;->useTime:Ljava/math/BigInteger;

    return-void
.end method
