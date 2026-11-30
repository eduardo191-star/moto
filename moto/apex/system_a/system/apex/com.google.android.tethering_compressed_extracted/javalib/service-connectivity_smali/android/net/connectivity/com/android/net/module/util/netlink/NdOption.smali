.class public Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;
.super Ljava/lang/Object;
.source "NdOption.java"


# static fields
.field public static final UNKNOWN:Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;


# instance fields
.field public final length:I

.field public final type:B


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 90
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;-><init>(BI)V

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;->UNKNOWN:Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;

    return-void
.end method

.method constructor <init>(BI)V
    .registers 3

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-byte p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;->type:B

    .line 37
    iput p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;->length:I

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;
    .registers 4

    .line 56
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ge v0, v1, :cond_9

    return-object v2

    .line 59
    :cond_9
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    .line 60
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    if-nez v1, :cond_22

    return-object v2

    :cond_22
    const/4 v2, 0x3

    if-eq v0, v2, :cond_4c

    const/16 v2, 0x19

    if-eq v0, v2, :cond_47

    const/16 v2, 0x26

    if-eq v0, v2, :cond_42

    .line 74
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    mul-int/lit8 v1, v1, 0x8

    add-int/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 75
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 76
    sget-object p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;->UNKNOWN:Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;

    return-object p0

    .line 65
    :cond_42
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPref64;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPref64;

    move-result-object p0

    return-object p0

    .line 68
    :cond_47
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptRdnss;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptRdnss;

    move-result-object p0

    return-object p0

    .line 71
    :cond_4c
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPio;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPio;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    .line 87
    iget-byte v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;->type:B

    invoke-static {v0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;->length:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "NdOption(%d, %d)"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
