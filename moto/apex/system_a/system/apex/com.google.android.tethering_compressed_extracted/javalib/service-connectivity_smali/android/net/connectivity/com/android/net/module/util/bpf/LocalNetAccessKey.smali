.class public Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "LocalNetAccessKey.java"


# instance fields
.field public final ifIndex:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final lpmBitlen:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final protocol:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final remoteAddress:Ljava/net/InetAddress;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->IpAddress:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final remotePort:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x4
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->UBE16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(JJLjava/net/InetAddress;II)V
    .registers 8

    .line 37
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 38
    iput-wide p1, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->lpmBitlen:J

    .line 39
    iput-wide p3, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->ifIndex:J

    .line 40
    iput p6, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->protocol:I

    .line 41
    iput p7, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->remotePort:I

    .line 42
    iput-object p5, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->remoteAddress:Ljava/net/InetAddress;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 15

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LocalNetAccessKey{lpmBitlen="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->lpmBitlen:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 49
    iget-wide v1, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->lpmBitlen:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    .line 52
    const-string v6, " ??"

    if-gtz v5, :cond_24

    iget-wide v7, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->ifIndex:J

    cmp-long v7, v7, v3

    if-eqz v7, :cond_24

    invoke-virtual {v0, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_24
    if-gtz v5, :cond_2c

    .line 53
    iget-wide v7, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->ifIndex:J

    cmp-long v7, v7, v3

    if-eqz v7, :cond_42

    :cond_2c
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ifIndex="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v8, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->ifIndex:J

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_42
    const-wide/16 v7, 0x20

    .line 54
    const-string v9, "/"

    if-lez v5, :cond_63

    cmp-long v5, v1, v7

    if-gez v5, :cond_63

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "[LE]"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_63
    sub-long v7, v1, v7

    cmp-long v5, v7, v3

    if-gtz v5, :cond_75

    .line 58
    iget-object v10, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->remoteAddress:Ljava/net/InetAddress;

    invoke-virtual {v10}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v10

    if-nez v10, :cond_75

    invoke-virtual {v0, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_75
    if-gtz v5, :cond_7f

    .line 59
    iget-object v10, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->remoteAddress:Ljava/net/InetAddress;

    invoke-virtual {v10}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v10

    if-nez v10, :cond_ea

    .line 60
    :cond_7f
    const-string v10, " remoteAddress="

    invoke-virtual {v0, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 61
    iget-object v10, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->remoteAddress:Ljava/net/InetAddress;

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    .line 62
    const-string v11, "/::ffff:"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    const-wide/16 v12, 0x80

    if-eqz v11, :cond_be

    const/16 v5, 0x8

    .line 63
    invoke-virtual {v10, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide/16 v10, 0x60

    cmp-long v5, v7, v10

    if-ltz v5, :cond_ea

    cmp-long v5, v7, v12

    if-gez v5, :cond_ea

    .line 64
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-long v7, v1, v12

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_ea

    .line 65
    :cond_be
    invoke-virtual {v10, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_e6

    const/4 v11, 0x1

    .line 66
    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-ltz v5, :cond_ea

    cmp-long v5, v7, v12

    if-gez v5, :cond_ea

    .line 67
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_ea

    .line 69
    :cond_e6
    invoke-virtual {v0, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_ea
    :goto_ea
    const-wide/16 v7, 0xa0

    sub-long v7, v1, v7

    cmp-long v5, v7, v3

    if-gtz v5, :cond_fa

    .line 75
    iget v10, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->protocol:I

    if-eqz v10, :cond_fa

    invoke-virtual {v0, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_fa
    if-gtz v5, :cond_100

    .line 76
    iget v10, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->protocol:I

    if-eqz v10, :cond_116

    :cond_100
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " protocol="

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->protocol:I

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_116
    const-wide/16 v10, 0x10

    if-lez v5, :cond_135

    cmp-long v5, v7, v10

    if-gez v5, :cond_135

    .line 77
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "[LE16]"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_135
    const-wide/16 v7, 0xb0

    sub-long/2addr v1, v7

    cmp-long v3, v1, v3

    if-gtz v3, :cond_144

    .line 81
    iget v4, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->remotePort:I

    if-eqz v4, :cond_144

    invoke-virtual {v0, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_144
    if-gtz v3, :cond_14a

    .line 82
    iget v4, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->remotePort:I

    if-eqz v4, :cond_160

    :cond_14a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " remotePort="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;->remotePort:I

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_160
    if-lez v3, :cond_17d

    cmp-long p0, v1, v10

    if-gez p0, :cond_17d

    .line 83
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "[BE16]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 86
    :cond_17d
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
