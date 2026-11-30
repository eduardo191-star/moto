.class public Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructXfrmSelector.java"


# static fields
.field public static final STRUCT_SIZE:I = 0x38


# instance fields
.field public final dPort:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->UBE16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final dPortMask:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->UBE16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final ifIndex:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0xa
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final nestedStructDAddr:[B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        arraysize = 0x10
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ByteArray:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final nestedStructSAddr:[B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        arraysize = 0x10
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ByteArray:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final prefixlenD:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x7
        padding = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final prefixlenS:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x8
        padding = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final proto:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x9
        padding = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final sPort:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x4
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->UBE16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final sPortMask:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x5
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->UBE16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final selectorFamily:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x6
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final user:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0xb
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(I)V
    .registers 16

    const/16 v0, 0x10

    .line 118
    new-array v2, v0, [B

    new-array v3, v0, [B

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v1, p0

    move v8, p1

    invoke-direct/range {v1 .. v13}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;-><init>([B[BIIIIISSSII)V

    return-void
.end method

.method public constructor <init>([B[BIIIIISSSII)V
    .registers 13

    .line 101
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 102
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;->nestedStructDAddr:[B

    .line 103
    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;->nestedStructSAddr:[B

    .line 104
    iput p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;->dPort:I

    .line 105
    iput p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;->dPortMask:I

    .line 106
    iput p5, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;->sPort:I

    .line 107
    iput p6, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;->sPortMask:I

    .line 108
    iput p7, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;->selectorFamily:I

    .line 109
    iput-short p8, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;->prefixlenD:S

    .line 110
    iput-short p9, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;->prefixlenS:S

    .line 111
    iput-short p10, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;->proto:S

    .line 112
    iput p11, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;->ifIndex:I

    .line 113
    iput p12, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmSelector;->user:I

    return-void
.end method
