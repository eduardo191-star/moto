.class public Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;
.super Ljava/lang/Object;
.source "TlvDatum.java"


# instance fields
.field public final literalValue:[B


# direct methods
.method public constructor <init>(B)V
    .registers 4

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 189
    new-array v0, v0, [B

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    iput-object v0, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;->literalValue:[B

    return-void
.end method

.method public constructor <init>(BB)V
    .registers 5

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 193
    new-array v0, v0, [B

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    const/4 p1, 0x1

    aput-byte p2, v0, p1

    iput-object v0, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;->literalValue:[B

    return-void
.end method

.method public constructor <init>([B)V
    .registers 2

    .line 184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 185
    iput-object p1, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;->literalValue:[B

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    if-eqz p1, :cond_1c

    .line 206
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_11

    goto :goto_1c

    .line 210
    :cond_11
    iget-object p0, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;->literalValue:[B

    check-cast p1, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    iget-object p1, p1, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;->literalValue:[B

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0

    :cond_1c
    :goto_1c
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 215
    iget-object p0, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;->literalValue:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 198
    iget-object p0, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;->literalValue:[B

    invoke-static {p0}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
