.class public abstract Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Null;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1Null.java"


# static fields
.field static final TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 11
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Null$1;

    const-class v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Null;

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Null$1;-><init>(Ljava/lang/Class;I)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Null;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 62
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    return-void
.end method

.method static createPrimitive([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Null;
    .registers 1

    .line 88
    array-length p0, p0

    if-nez p0, :cond_6

    .line 92
    sget-object p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERNull;->INSTANCE:Lcom/android/wifi/x/org/bouncycastle/asn1/DERNull;

    return-object p0

    .line 90
    :cond_6
    const-string p0, "malformed NULL encoding encountered"

    invoke-static {p0}, Lcom/android/server/wifi/WifiInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 2

    .line 73
    instance-of p0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Null;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    const/4 p0, 0x1

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 0
    const/4 p0, -0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 83
    const-string p0, "NULL"

    return-object p0
.end method
