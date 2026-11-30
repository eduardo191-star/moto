.class public Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1Boolean.java"


# static fields
.field public static final FALSE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;

.field public static final TRUE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;

.field static final TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;


# instance fields
.field private final value:B


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 19
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean$1;

    const-class v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean$1;-><init>(Ljava/lang/Class;I)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    .line 30
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;-><init>(B)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;->FALSE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;

    .line 31
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;-><init>(B)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;->TRUE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;

    return-void
.end method

.method private constructor <init>(B)V
    .registers 2

    .line 113
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    .line 114
    iput-byte p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;->value:B

    return-void
.end method

.method static createPrimitive([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;
    .registers 3

    .line 166
    array-length v0, p0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_18

    const/4 v0, 0x0

    .line 171
    aget-byte p0, p0, v0

    const/4 v0, -0x1

    if-eq p0, v0, :cond_15

    if-eqz p0, :cond_12

    .line 176
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;-><init>(B)V

    return-object v0

    .line 174
    :cond_12
    sget-object p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;->FALSE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;

    return-object p0

    .line 175
    :cond_15
    sget-object p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;->TRUE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;

    return-object p0

    .line 168
    :cond_18
    const-string p0, "BOOLEAN value should have 1 byte in it"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 4

    .line 139
    instance-of v0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 144
    :cond_6
    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;

    .line 146
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;->isTrue()Z

    move-result p0

    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;->isTrue()Z

    move-result p1

    if-ne p0, p1, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    return v1
.end method

.method encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 4

    const/4 v0, 0x1

    .line 134
    iget-byte p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;->value:B

    invoke-virtual {p1, p2, v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeEncodingDL(ZIB)V

    return-void
.end method

.method encodeConstructed()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method encodedLength(Z)I
    .registers 2

    const/4 p0, 0x1

    .line 129
    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfEncodingDL(ZI)I

    move-result p0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 151
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;->isTrue()Z

    move-result p0

    return p0
.end method

.method public isTrue()Z
    .registers 1

    .line 119
    iget-byte p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;->value:B

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 156
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;->isTrue()Z

    move-result p0

    if-eqz p0, :cond_9

    sget-object p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;->TRUE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;

    return-object p0

    :cond_9
    sget-object p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;->FALSE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 161
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Boolean;->isTrue()Z

    move-result p0

    if-eqz p0, :cond_9

    const-string p0, "TRUE"

    return-object p0

    :cond_9
    const-string p0, "FALSE"

    return-object p0
.end method
