.class public Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructXfrmUsersaId.java"


# static fields
.field public static final STRUCT_SIZE:I = 0x18


# instance fields
.field public final family:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field private final mDestXfrmAddressT:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Computed;
    .end annotation
.end field

.field public final nestedStructDAddr:[B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        arraysize = 0x10
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ByteArray:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final proto:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        padding = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final spi:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->UBE32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/net/InetAddress;JIS)V
    .registers 7

    .line 74
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;-><init>(Ljava/net/InetAddress;)V

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object p1

    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;-><init>([BJIS)V

    return-void
.end method

.method public constructor <init>([BJIS)V
    .registers 6

    .line 62
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 63
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;->nestedStructDAddr:[B

    .line 64
    iput-wide p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;->spi:J

    .line 65
    iput p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;->family:I

    .line 66
    iput-short p5, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;->proto:S

    .line 68
    new-instance p2, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;

    invoke-direct {p2, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;-><init>([B)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;->mDestXfrmAddressT:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;

    return-void
.end method


# virtual methods
.method public getDestAddress()Ljava/net/InetAddress;
    .registers 2

    .line 79
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;->mDestXfrmAddressT:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;->family:I

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;->getAddress(I)Ljava/net/InetAddress;

    move-result-object p0

    return-object p0
.end method
