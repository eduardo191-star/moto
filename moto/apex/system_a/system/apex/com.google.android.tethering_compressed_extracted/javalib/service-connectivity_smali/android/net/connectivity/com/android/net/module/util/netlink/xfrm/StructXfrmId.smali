.class public Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructXfrmId.java"


# static fields
.field public static final STRUCT_SIZE:I = 0x18


# instance fields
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
        order = 0x2
        padding = 0x3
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
.method public constructor <init>(Ljava/net/InetAddress;JS)V
    .registers 6

    .line 65
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;-><init>(Ljava/net/InetAddress;)V

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object p1

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;-><init>([BJS)V

    return-void
.end method

.method public constructor <init>([BJS)V
    .registers 5

    .line 55
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 56
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;->nestedStructDAddr:[B

    .line 57
    iput-wide p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;->spi:J

    .line 58
    iput-short p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;->proto:S

    .line 60
    new-instance p2, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;

    invoke-direct {p2, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;-><init>([B)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;->mDestXfrmAddressT:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;

    return-void
.end method


# virtual methods
.method public getDestAddress(I)Ljava/net/InetAddress;
    .registers 2

    .line 70
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmId;->mDestXfrmAddressT:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;->getAddress(I)Ljava/net/InetAddress;

    move-result-object p0

    return-object p0
.end method
