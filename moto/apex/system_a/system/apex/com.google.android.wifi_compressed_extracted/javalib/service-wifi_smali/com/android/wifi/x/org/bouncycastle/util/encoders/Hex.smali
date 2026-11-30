.class public abstract Lcom/android/wifi/x/org/bouncycastle/util/encoders/Hex;
.super Ljava/lang/Object;
.source "Hex.java"


# static fields
.field private static final encoder:Lcom/android/wifi/x/org/bouncycastle/util/encoders/HexEncoder;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 14
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/util/encoders/HexEncoder;

    invoke-direct {v0}, Lcom/android/wifi/x/org/bouncycastle/util/encoders/HexEncoder;-><init>()V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/util/encoders/Hex;->encoder:Lcom/android/wifi/x/org/bouncycastle/util/encoders/HexEncoder;

    return-void
.end method

.method public static encode([B)[B
    .registers 3

    const/4 v0, 0x0

    .line 39
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/android/wifi/x/org/bouncycastle/util/encoders/Hex;->encode([BII)[B

    move-result-object p0

    return-object p0
.end method

.method public static encode([BII)[B
    .registers 5

    .line 52
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 56
    :try_start_5
    sget-object v1, Lcom/android/wifi/x/org/bouncycastle/util/encoders/Hex;->encoder:Lcom/android/wifi/x/org/bouncycastle/util/encoders/HexEncoder;

    invoke-virtual {v1, p0, p1, p2, v0}, Lcom/android/wifi/x/org/bouncycastle/util/encoders/HexEncoder;->encode([BIILjava/io/OutputStream;)I
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_a} :catch_f

    .line 63
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catch_f
    move-exception p0

    .line 60
    new-instance p1, Lcom/android/wifi/x/org/bouncycastle/util/encoders/EncoderException;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "exception encoding Hex string: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Lcom/android/wifi/x/org/bouncycastle/util/encoders/EncoderException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method
