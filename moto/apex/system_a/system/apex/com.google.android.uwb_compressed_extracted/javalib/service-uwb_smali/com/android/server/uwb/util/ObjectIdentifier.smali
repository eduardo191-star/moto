.class public Lcom/android/server/uwb/util/ObjectIdentifier;
.super Ljava/lang/Object;
.source "ObjectIdentifier.java"


# static fields
.field public static final INVALID_OID:Lcom/android/server/uwb/util/ObjectIdentifier;


# instance fields
.field public final value:[B


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x1

    .line 28
    new-array v0, v0, [B

    const/4 v1, 0x0

    aput-byte v1, v0, v1

    .line 29
    invoke-static {v0}, Lcom/android/server/uwb/util/ObjectIdentifier;->fromBytes([B)Lcom/android/server/uwb/util/ObjectIdentifier;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/util/ObjectIdentifier;->INVALID_OID:Lcom/android/server/uwb/util/ObjectIdentifier;

    return-void
.end method

.method private constructor <init>([B)V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/android/server/uwb/util/ObjectIdentifier;->value:[B

    return-void
.end method

.method public static fromBytes([B)Lcom/android/server/uwb/util/ObjectIdentifier;
    .registers 2

    .line 41
    array-length v0, p0

    if-nez v0, :cond_5

    const/4 p0, 0x0

    return-object p0

    .line 44
    :cond_5
    new-instance v0, Lcom/android/server/uwb/util/ObjectIdentifier;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/util/ObjectIdentifier;-><init>([B)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    if-eqz p1, :cond_16

    .line 52
    instance-of v0, p1, Lcom/android/server/uwb/util/ObjectIdentifier;

    if-nez v0, :cond_b

    goto :goto_16

    .line 56
    :cond_b
    iget-object p0, p0, Lcom/android/server/uwb/util/ObjectIdentifier;->value:[B

    check-cast p1, Lcom/android/server/uwb/util/ObjectIdentifier;

    iget-object p1, p1, Lcom/android/server/uwb/util/ObjectIdentifier;->value:[B

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0

    :cond_16
    :goto_16
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 61
    iget-object p0, p0, Lcom/android/server/uwb/util/ObjectIdentifier;->value:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    return p0
.end method
