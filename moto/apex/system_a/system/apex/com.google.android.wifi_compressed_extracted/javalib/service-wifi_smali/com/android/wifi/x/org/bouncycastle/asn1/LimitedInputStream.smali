.class abstract Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;
.super Ljava/io/InputStream;
.source "LimitedInputStream.java"


# instance fields
.field protected final _in:Ljava/io/InputStream;

.field private _limit:I


# direct methods
.method constructor <init>(Ljava/io/InputStream;I)V
    .registers 3

    .line 17
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->_in:Ljava/io/InputStream;

    .line 19
    iput p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->_limit:I

    return-void
.end method


# virtual methods
.method getLimit()I
    .registers 1

    .line 24
    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->_limit:I

    return p0
.end method

.method protected setParentEofDetect(Z)V
    .registers 3

    .line 29
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->_in:Ljava/io/InputStream;

    instance-of v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;

    if-eqz v0, :cond_b

    .line 31
    check-cast p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->setEofOn00(Z)V

    :cond_b
    return-void
.end method
