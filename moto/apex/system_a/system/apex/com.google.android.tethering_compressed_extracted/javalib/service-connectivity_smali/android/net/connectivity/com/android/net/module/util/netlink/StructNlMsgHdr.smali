.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;
.super Ljava/lang/Object;
.source "StructNlMsgHdr.java"


# instance fields
.field public nlmsg_flags:S

.field public nlmsg_len:I

.field public nlmsg_pid:I

.field public nlmsg_seq:I

.field public nlmsg_type:S


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 129
    iput v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    .line 130
    iput-short v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    .line 131
    iput-short v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    .line 132
    iput v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_seq:I

    .line 133
    iput v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_pid:I

    return-void
.end method

.method public constructor <init>(ISSI)V
    .registers 5

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    add-int/lit8 p1, p1, 0x10

    .line 137
    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    .line 138
    iput-short p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    .line 139
    iput-short p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    .line 140
    iput p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_seq:I

    const/4 p1, 0x0

    .line 141
    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_pid:I

    return-void
.end method

.method private static hasAvailableSpace(Ljava/nio/ByteBuffer;)Z
    .registers 2

    if-eqz p0, :cond_c

    .line 95
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    const/16 v0, 0x10

    if-lt p0, v0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;
    .registers 4

    .line 103
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->hasAvailableSpace(Ljava/nio/ByteBuffer;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 108
    :cond_8
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;-><init>()V

    .line 109
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    iput v2, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    .line 110
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    iput-short v2, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    .line 111
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    iput-short v2, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    .line 112
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    iput v2, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_seq:I

    .line 113
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    iput p0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_pid:I

    .line 115
    iget p0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    const/16 v2, 0x10

    if-ge p0, v2, :cond_32

    return-object v1

    :cond_32
    return-object v0
.end method

.method private static stringForNlMsgFlags(S)Ljava/lang/String;
    .registers 5

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    and-int/lit8 v1, p0, 0x1

    if-eqz v1, :cond_e

    .line 55
    const-string v1, "NLM_F_REQUEST"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_e
    and-int/lit8 v1, p0, 0x2

    .line 57
    const-string v2, "|"

    if-eqz v1, :cond_22

    .line 58
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_1d

    .line 59
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    :cond_1d
    const-string v1, "NLM_F_MULTI"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_22
    and-int/lit8 v1, p0, 0x4

    if-eqz v1, :cond_34

    .line 64
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_2f

    .line 65
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    :cond_2f
    const-string v1, "NLM_F_ACK"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_34
    and-int/lit8 v1, p0, 0x8

    if-eqz v1, :cond_46

    .line 70
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_41

    .line 71
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    :cond_41
    const-string v1, "NLM_F_ECHO"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_46
    and-int/lit16 v1, p0, 0x300

    const/16 v3, 0x300

    if-ne v1, v3, :cond_5b

    .line 76
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_55

    .line 77
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    :cond_55
    const-string p0, "NLM_F_DUMP"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_80

    :cond_5b
    and-int/lit16 v1, p0, 0x100

    if-eqz v1, :cond_6e

    .line 81
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_68

    .line 82
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    :cond_68
    const-string p0, "NLM_F_ROOT"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_80

    :cond_6e
    and-int/lit16 p0, p0, 0x200

    if-eqz p0, :cond_80

    .line 86
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_7b

    .line 87
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    :cond_7b
    const-string p0, "NLM_F_MATCH"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    :cond_80
    :goto_80
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public pack(Ljava/nio/ByteBuffer;)V
    .registers 3

    .line 151
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 152
    iget-short v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 153
    iget-short v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 154
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_seq:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 155
    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_pid:I

    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    .line 160
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->toString(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString(Ljava/lang/Integer;)Ljava/lang/String;
    .registers 6

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-short v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_15

    move-object p1, v1

    goto :goto_1f

    .line 175
    :cond_15
    iget-short v3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v3, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->stringForNlMsgType(SI)Ljava/lang/String;

    move-result-object p1

    :goto_1f
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 177
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-short v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    .line 178
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->stringForNlMsgFlags(S)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 179
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "StructNlMsgHdr{ nlmsg_len{"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "}, nlmsg_type{"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "}, nlmsg_flags{"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "}, nlmsg_seq{"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_seq:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "}, nlmsg_pid{"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_pid:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "} }"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
