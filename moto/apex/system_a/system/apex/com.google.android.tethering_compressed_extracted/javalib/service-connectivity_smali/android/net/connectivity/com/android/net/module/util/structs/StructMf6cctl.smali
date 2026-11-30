.class public Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructMf6cctl.java"


# instance fields
.field public final groupAddress:[B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        arraysize = 0x10
        order = 0x8
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ByteArray:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final groupFamily:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x5
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final groupFlowinfo:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x7
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final groupPort:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x6
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final groupScopeId:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x9
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final mf6ccIfset:[B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        arraysize = 0x20
        order = 0xb
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ByteArray:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final mf6ccParent:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0xa
        padding = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final originAddress:[B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        arraysize = 0x10
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ByteArray:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final originFamily:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final originFlowinfo:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final originPort:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final originScopeId:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x4
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method private constructor <init>(IIJ[BJIIJ[BJI[B)V
    .registers 17

    .line 70
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 71
    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;->originFamily:I

    .line 72
    iput p2, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;->originPort:I

    .line 73
    iput-wide p3, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;->originFlowinfo:J

    .line 74
    iput-object p5, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;->originAddress:[B

    .line 75
    iput-wide p6, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;->originScopeId:J

    .line 76
    iput p8, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;->groupFamily:I

    .line 77
    iput p9, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;->groupPort:I

    .line 78
    iput-wide p10, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;->groupFlowinfo:J

    .line 79
    iput-object p12, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;->groupAddress:[B

    .line 80
    iput-wide p13, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;->groupScopeId:J

    .line 81
    iput p15, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;->mf6ccParent:I

    move-object/from16 p1, p16

    .line 82
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;->mf6ccIfset:[B

    return-void
.end method

.method public constructor <init>(Ljava/net/Inet6Address;Ljava/net/Inet6Address;ILjava/util/Set;)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/net/Inet6Address;",
            "Ljava/net/Inet6Address;",
            "I",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 62
    sget v1, Landroid/system/OsConstants;->AF_INET6:I

    invoke-virtual/range {p1 .. p1}, Ljava/net/Inet6Address;->getAddress()[B

    move-result-object v5

    .line 63
    invoke-virtual/range {p2 .. p2}, Ljava/net/Inet6Address;->getAddress()[B

    move-result-object v12

    const-wide/16 v13, 0x0

    .line 64
    invoke-static/range {p4 .. p4}, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;->getMf6ccIfsetBytes(Ljava/util/Set;)[B

    move-result-object v16

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v6, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    move v8, v1

    move-object/from16 v0, p0

    move/from16 v15, p3

    .line 62
    invoke-direct/range {v0 .. v16}, Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;-><init>(IIJ[BJIIJ[BJI[B)V

    return-void
.end method

.method private static getMf6ccIfsetBytes(Ljava/util/Set;)[B
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)[B"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const/16 v0, 0x20

    .line 87
    new-array v1, v0, [B

    .line 88
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 89
    div-int/lit8 v3, v2, 0x8

    if-ge v3, v0, :cond_29

    .line 94
    rem-int/lit8 v2, v2, 0x8

    .line 95
    aget-byte v4, v1, v3

    const/4 v5, 0x1

    shl-int v2, v5, v2

    int-to-byte v2, v2

    or-int/2addr v2, v4

    int-to-byte v2, v2

    aput-byte v2, v1, v3

    goto :goto_8

    .line 92
    :cond_29
    const-string p0, "Invalid oif index"

    invoke-static {p0, v2}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0

    :cond_30
    return-object v1
.end method
