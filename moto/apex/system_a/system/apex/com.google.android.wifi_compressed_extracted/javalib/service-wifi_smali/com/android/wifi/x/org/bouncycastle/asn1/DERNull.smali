.class public Lcom/android/wifi/x/org/bouncycastle/asn1/DERNull;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Null;
.source "DERNull.java"


# static fields
.field public static final INSTANCE:Lcom/android/wifi/x/org/bouncycastle/asn1/DERNull;

.field private static final zeroBytes:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 13
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERNull;

    invoke-direct {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERNull;-><init>()V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERNull;->INSTANCE:Lcom/android/wifi/x/org/bouncycastle/asn1/DERNull;

    const/4 v0, 0x0

    .line 15
    new-array v0, v0, [B

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERNull;->zeroBytes:[B

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Null;-><init>()V

    return-void
.end method


# virtual methods
.method encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 4

    const/4 p0, 0x5

    .line 33
    sget-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERNull;->zeroBytes:[B

    invoke-virtual {p1, p2, p0, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeEncodingDL(ZI[B)V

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

    const/4 p0, 0x0

    .line 28
    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfEncodingDL(ZI)I

    move-result p0

    return p0
.end method
