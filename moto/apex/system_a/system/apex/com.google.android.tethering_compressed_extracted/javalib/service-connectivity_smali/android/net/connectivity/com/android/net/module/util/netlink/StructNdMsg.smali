.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;
.super Ljava/lang/Object;
.source "StructNdMsg.java"


# static fields
.field public static NTF_MASTER:B = 0x4t

.field public static NTF_PROXY:B = 0x8t

.field public static NTF_ROUTER:B = -0x80t

.field public static NTF_SELF:B = 0x2t

.field public static NTF_USE:B = 0x1t


# instance fields
.field public ndm_family:B

.field public ndm_flags:B

.field public ndm_ifindex:I

.field public ndm_state:S

.field public ndm_type:B


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    sget v0, Landroid/system/OsConstants;->AF_UNSPEC:I

    int-to-byte v0, v0

    iput-byte v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->ndm_family:B

    return-void
.end method

.method private static hasAvailableSpace(Ljava/nio/ByteBuffer;)Z
    .registers 2

    if-eqz p0, :cond_c

    .line 119
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    const/16 v0, 0xc

    if-lt p0, v0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;
    .registers 3

    .line 130
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->hasAvailableSpace(Ljava/nio/ByteBuffer;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 135
    :cond_8
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;-><init>()V

    .line 136
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    iput-byte v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->ndm_family:B

    .line 137
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    .line 138
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    .line 139
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->ndm_ifindex:I

    .line 140
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    iput-short v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->ndm_state:S

    .line 141
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    iput-byte v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->ndm_flags:B

    .line 142
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    iput-byte p0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->ndm_type:B

    return-object v0
.end method

.method private static stringForNudFlags(B)Ljava/lang/String;
    .registers 4

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 88
    sget-byte v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->NTF_USE:B

    and-int/2addr v1, p0

    if-eqz v1, :cond_f

    .line 89
    const-string v1, "NTF_USE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    :cond_f
    sget-byte v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->NTF_SELF:B

    and-int/2addr v1, p0

    const-string v2, "|"

    if-eqz v1, :cond_24

    .line 92
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_1f

    .line 93
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    :cond_1f
    const-string v1, "NTF_SELF"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    :cond_24
    sget-byte v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->NTF_MASTER:B

    and-int/2addr v1, p0

    if-eqz v1, :cond_37

    .line 98
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_32

    .line 99
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    :cond_32
    const-string v1, "NTF_MASTER"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    :cond_37
    sget-byte v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->NTF_PROXY:B

    and-int/2addr v1, p0

    if-eqz v1, :cond_4a

    .line 104
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_45

    .line 105
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    :cond_45
    const-string v1, "NTF_PROXY"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    :cond_4a
    sget-byte v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->NTF_ROUTER:B

    and-int/2addr p0, v1

    if-eqz p0, :cond_5d

    .line 110
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_58

    .line 111
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    :cond_58
    const-string p0, "NTF_ROUTER"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    :cond_5d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static stringForNudState(S)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_4a

    const/4 v0, 0x1

    if-eq p0, v0, :cond_47

    const/4 v0, 0x2

    if-eq p0, v0, :cond_44

    const/4 v0, 0x4

    if-eq p0, v0, :cond_41

    const/16 v0, 0x8

    if-eq p0, v0, :cond_3e

    const/16 v0, 0x10

    if-eq p0, v0, :cond_3b

    const/16 v0, 0x20

    if-eq p0, v0, :cond_38

    const/16 v0, 0x40

    if-eq p0, v0, :cond_35

    const/16 v0, 0x80

    if-eq p0, v0, :cond_32

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unknown NUD state: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 58
    :cond_32
    const-string p0, "NUD_PERMANENT"

    return-object p0

    .line 57
    :cond_35
    const-string p0, "NUD_NOARP"

    return-object p0

    .line 56
    :cond_38
    const-string p0, "NUD_FAILED"

    return-object p0

    .line 55
    :cond_3b
    const-string p0, "NUD_PROBE"

    return-object p0

    .line 54
    :cond_3e
    const-string p0, "NUD_DELAY"

    return-object p0

    .line 53
    :cond_41
    const-string p0, "NUD_STALE"

    return-object p0

    .line 52
    :cond_44
    const-string p0, "NUD_REACHABLE"

    return-object p0

    .line 51
    :cond_47
    const-string p0, "NUD_INCOMPLETE"

    return-object p0

    .line 50
    :cond_4a
    const-string p0, "NUD_NONE"

    return-object p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 6

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-short v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->ndm_state:S

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->ndm_state:S

    invoke-static {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->stringForNudState(S)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 189
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->ndm_flags:B

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->ndm_flags:B

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->stringForNudFlags(B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 190
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "StructNdMsg{ family{"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->ndm_family:B

    .line 191
    invoke-static {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->stringForAddressFamily(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "}, ifindex{"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->ndm_ifindex:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "}, state{"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "}, flags{"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "}, type{"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->ndm_type:B

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "} }"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
