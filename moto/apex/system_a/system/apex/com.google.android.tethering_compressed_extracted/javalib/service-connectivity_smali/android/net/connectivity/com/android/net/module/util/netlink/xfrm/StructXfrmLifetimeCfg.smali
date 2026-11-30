.class public Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructXfrmLifetimeCfg.java"


# static fields
.field public static final STRUCT_SIZE:I = 0x40


# instance fields
.field public final hardAddExpiresSeconds:Ljava/math/BigInteger;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x5
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final hardByteLimit:Ljava/math/BigInteger;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final hardPacketLimit:Ljava/math/BigInteger;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final hardUseExpiresSeconds:Ljava/math/BigInteger;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x7
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final softAddExpiresSeconds:Ljava/math/BigInteger;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x4
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final softByteLimit:Ljava/math/BigInteger;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final softPacketLimit:Ljava/math/BigInteger;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final softUseExpiresSeconds:Ljava/math/BigInteger;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x6
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U64:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 10

    .line 96
    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkMessage;->XFRM_INF:Ljava/math/BigInteger;

    sget-object v5, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    move-object v2, v1

    move-object v3, v1

    move-object v4, v1

    move-object v6, v5

    move-object v7, v5

    move-object v8, v5

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    return-void
.end method

.method public constructor <init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;)V
    .registers 9

    .line 83
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 84
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;->softByteLimit:Ljava/math/BigInteger;

    .line 85
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;->hardByteLimit:Ljava/math/BigInteger;

    .line 86
    iput-object p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;->softPacketLimit:Ljava/math/BigInteger;

    .line 87
    iput-object p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;->hardPacketLimit:Ljava/math/BigInteger;

    .line 88
    iput-object p5, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;->softAddExpiresSeconds:Ljava/math/BigInteger;

    .line 89
    iput-object p6, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;->hardAddExpiresSeconds:Ljava/math/BigInteger;

    .line 90
    iput-object p7, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;->softUseExpiresSeconds:Ljava/math/BigInteger;

    .line 91
    iput-object p8, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;->hardUseExpiresSeconds:Ljava/math/BigInteger;

    return-void
.end method
