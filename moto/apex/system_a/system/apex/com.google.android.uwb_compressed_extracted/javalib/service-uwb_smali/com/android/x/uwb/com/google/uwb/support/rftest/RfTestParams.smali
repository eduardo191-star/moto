.class public abstract Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;
.super Lcom/android/x/uwb/com/google/uwb/support/base/Params;
.source "RfTestParams.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;-><init>()V

    return-void
.end method

.method public static byteArrayToIntArray([B)[I
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 154
    :cond_4
    array-length v0, p0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_11

    .line 156
    aget-byte v3, p0, v2

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_11
    return-object v1
.end method

.method public static intArrayToByteArray([I)[B
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 141
    :cond_4
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 142
    :goto_8
    array-length v2, p0

    if-ge v1, v2, :cond_13

    .line 143
    aget v2, p0, v1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_13
    return-object v0
.end method

.method public static isCorrectProtocol(Landroid/os/PersistableBundle;)Z
    .registers 2

    .line 40
    const-string v0, "rftest"

    invoke-static {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->isProtocol(Landroid/os/PersistableBundle;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final getProtocolName()Ljava/lang/String;
    .registers 1

    .line 35
    const-string p0, "rftest"

    return-object p0
.end method
