.class public Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructXfrmUsersaInfo.java"


# static fields
.field private static final NESTED_STRUCTS_SIZE:I = 0xcc

.field public static final STRUCT_SIZE:I = 0xe0


# instance fields
.field public final family:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final flags:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x6
        padding = 0x7
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field private final mSourceXfrmAddressT:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Computed;
    .end annotation
.end field

.field private final mXfrmCurrentLifetime:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Computed;
    .end annotation
.end field

.field private final mXfrmId:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Computed;
    .end annotation
.end field

.field private final mXfrmLifetime:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Computed;
    .end annotation
.end field

.field private final mXfrmSelector:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Computed;
    .end annotation
.end field

.field private final mXfrmStats:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmStats;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Computed;
    .end annotation
.end field

.field public final mode:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x4
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final nestedStructs:[B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        arraysize = 0xcc
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ByteArray:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final replayWindowLegacy:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x5
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final reqId:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final seq:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/net/InetAddress;Ljava/net/InetAddress;JJJSSSS)V
    .registers 28

    .line 182
    sget-object v3, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    sget v4, Landroid/system/OsConstants;->AF_UNSPEC:I

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    move-wide/from16 v9, p7

    move/from16 v11, p9

    move/from16 v12, p10

    move/from16 v13, p11

    move/from16 v14, p12

    invoke-direct/range {v0 .. v14}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;-><init>(Ljava/net/InetAddress;Ljava/net/InetAddress;Ljava/math/BigInteger;IJJJSSSS)V

    return-void
.end method

.method constructor <init>(Ljava/net/InetAddress;Ljava/net/InetAddress;Ljava/math/BigInteger;IJJJSSSS)V
    .registers 15

    .line 138
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 139
    iput-wide p7, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->seq:J

    .line 140
    iput-wide p9, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->reqId:J

    .line 141
    instance-of p7, p1, Ljava/net/Inet4Address;

    if-eqz p7, :cond_e

    sget p7, Landroid/system/OsConstants;->AF_INET:I

    goto :goto_10

    :cond_e
    sget p7, Landroid/system/OsConstants;->AF_INET6:I

    :goto_10
    iput p7, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->family:I

    .line 142
    iput-short p12, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mode:S

    .line 143
    iput-short p13, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->replayWindowLegacy:S

    .line 144
    iput-short p14, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->flags:S

    .line 146
    new-instance p7, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;

    invoke-direct {p7, p4}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;-><init>(I)V

    iput-object p7, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mXfrmSelector:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;

    .line 147
    new-instance p4, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;

    invoke-direct {p4, p1, p5, p6, p11}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;-><init>(Ljava/net/InetAddress;JS)V

    iput-object p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mXfrmId:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;

    .line 148
    new-instance p1, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;

    invoke-direct {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;-><init>(Ljava/net/InetAddress;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mSourceXfrmAddressT:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;

    .line 149
    new-instance p2, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;

    invoke-direct {p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;-><init>()V

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mXfrmLifetime:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;

    .line 150
    new-instance p5, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;

    sget-object p6, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    invoke-direct {p5, p6, p6, p3, p6}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    iput-object p5, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mXfrmCurrentLifetime:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;

    .line 153
    new-instance p3, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmStats;

    invoke-direct {p3}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmStats;-><init>()V

    iput-object p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mXfrmStats:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmStats;

    const/16 p6, 0xcc

    .line 155
    invoke-static {p6}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p6

    .line 156
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p8

    invoke-virtual {p6, p8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 158
    invoke-virtual {p7, p6}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    .line 159
    invoke-virtual {p4, p6}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    .line 160
    invoke-virtual {p1, p6}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    .line 161
    invoke-virtual {p2, p6}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    .line 162
    invoke-virtual {p5, p6}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    .line 163
    invoke-virtual {p3, p6}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    .line 165
    invoke-virtual {p6}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->nestedStructs:[B

    return-void
.end method

.method public constructor <init>([BJJISSS)V
    .registers 11

    .line 105
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 106
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->nestedStructs:[B

    .line 107
    iput-wide p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->seq:J

    .line 108
    iput-wide p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->reqId:J

    .line 109
    iput p6, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->family:I

    .line 110
    iput-short p7, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mode:S

    .line 111
    iput-short p8, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->replayWindowLegacy:S

    .line 112
    iput-short p9, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->flags:S

    .line 114
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 115
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 118
    const-class p2, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;

    invoke-static {p2, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mXfrmSelector:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;

    .line 119
    const-class p2, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;

    invoke-static {p2, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mXfrmId:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;

    .line 120
    const-class p2, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;

    invoke-static {p2, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mSourceXfrmAddressT:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;

    .line 121
    const-class p2, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;

    invoke-static {p2, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mXfrmLifetime:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCfg;

    .line 122
    const-class p2, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;

    invoke-static {p2, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mXfrmCurrentLifetime:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;

    .line 123
    const-class p2, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmStats;

    invoke-static {p2, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmStats;

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mXfrmStats:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmStats;

    return-void
.end method


# virtual methods
.method public getCurrentLifetime()Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;
    .registers 1

    .line 213
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mXfrmCurrentLifetime:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;

    return-object p0
.end method

.method public getDestAddress()Ljava/net/InetAddress;
    .registers 2

    .line 198
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mXfrmId:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->family:I

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;->getDestAddress(I)Ljava/net/InetAddress;

    move-result-object p0

    return-object p0
.end method

.method public getSpi()J
    .registers 3

    .line 208
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mXfrmId:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;

    iget-wide v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;->spi:J

    return-wide v0
.end method

.method public getSrcAddress()Ljava/net/InetAddress;
    .registers 2

    .line 203
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->mSourceXfrmAddressT:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->family:I

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;->getAddress(I)Ljava/net/InetAddress;

    move-result-object p0

    return-object p0
.end method
