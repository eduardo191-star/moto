.class public Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;
.super Ljava/lang/Object;
.source "StructGenNlMsgHdr.java"


# instance fields
.field public final command:S

.field public final reserved:S

.field public final version:B


# direct methods
.method public constructor <init>(S)V
    .registers 2

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-short p1, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->command:S

    const/4 p1, 0x1

    .line 39
    iput-byte p1, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->version:B

    const/4 p1, 0x0

    .line 40
    iput-short p1, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->reserved:S

    return-void
.end method

.method private constructor <init>(SBS)V
    .registers 4

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-short p1, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->command:S

    .line 45
    iput-byte p2, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->version:B

    .line 46
    iput-short p3, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->reserved:S

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;
    .registers 4

    if-eqz p0, :cond_1f

    .line 54
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_a

    goto :goto_1f

    .line 58
    :cond_a
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    int-to-short v0, v0

    .line 59
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 60
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p0

    .line 61
    new-instance v2, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;

    invoke-direct {v2, v0, v1, p0}, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;-><init>(SBS)V

    return-object v2

    :cond_1f
    :goto_1f
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_21

    .line 80
    instance-of v2, p1, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;

    if-nez v2, :cond_c

    goto :goto_21

    .line 81
    :cond_c
    check-cast p1, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;

    .line 82
    iget-short v2, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->command:S

    iget-short v3, p1, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->command:S

    if-ne v2, v3, :cond_21

    iget-byte v2, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->version:B

    iget-byte v3, p1, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->version:B

    if-ne v2, v3, :cond_21

    iget-short p0, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->reserved:S

    iget-short p1, p1, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->reserved:S

    if-ne p0, p1, :cond_21

    return v0

    :cond_21
    :goto_21
    return v1
.end method

.method public hashCode()I
    .registers 3

    .line 89
    iget-short v0, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->command:S

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    iget-byte v1, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->version:B

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    iget-short p0, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->reserved:S

    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public pack(Ljava/nio/ByteBuffer;)V
    .registers 4

    if-eqz p1, :cond_1c

    .line 68
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_a

    goto :goto_1c

    .line 72
    :cond_a
    iget-short v0, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->command:S

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 73
    iget-byte v0, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->version:B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 74
    iget-short p0, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->reserved:S

    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    :cond_1c
    :goto_1c
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StructGenNlMsgHdr{ command{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-short v1, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->command:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}, version{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->version:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}, reserved{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short p0, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->reserved:S

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "} }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
