.class Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;
.super Ljava/lang/Object;
.source "EapAkaSecurityContext.java"


# instance fields
.field private mAuts:[B

.field private mCk:[B

.field private mIk:[B

.field private mRes:[B

.field private mValid:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static from(Ljava/lang/String;)Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;
    .registers 3

    .line 59
    new-instance v0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;-><init>()V

    .line 60
    invoke-direct {v0, p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->parseResponseData(Ljava/lang/String;)V

    .line 61
    invoke-direct {v0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->isValid()Z

    move-result p0

    if-eqz p0, :cond_f

    return-object v0

    .line 62
    :cond_f
    new-instance p0, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;

    const/16 v0, 0x14

    const-string v1, "Invalid SIM EAP-AKA authentication response!"

    invoke-direct {p0, v0, v1}, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;-><init>(ILjava/lang/String;)V

    throw p0
.end method

.method private isValid()Z
    .registers 1

    .line 146
    iget-boolean p0, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->mValid:Z

    return p0
.end method

.method private parseResponseData(Ljava/lang/String;)V
    .registers 7

    .line 73
    const-string v0, "ServiceEntitlement"

    const-string v1, "Decoded response data length = "

    .line 76
    :try_start_4
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const/4 v2, 0x0

    invoke-static {p1, v2}, Landroid/util/Base64;->decode([BI)[B

    move-result-object p1

    .line 77
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v1, p1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " bytes"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_24
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_24} :catch_8b

    .line 82
    array-length v1, p1

    if-nez v1, :cond_28

    return-void

    .line 88
    :cond_28
    aget-byte v1, p1, v2

    const/16 v3, -0x25

    const/4 v4, 0x1

    if-ne v1, v3, :cond_62

    .line 91
    invoke-direct {p0, v4, p1}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->parseTag(I[B)[B

    move-result-object v1

    iput-object v1, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->mRes:[B

    if-nez v1, :cond_3d

    .line 93
    const-string p0, "Invalid data: can\'t parse RES!"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 97
    :cond_3d
    array-length v1, v1

    add-int/lit8 v1, v1, 0x2

    .line 98
    invoke-direct {p0, v1, p1}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->parseTag(I[B)[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->mCk:[B

    if-nez v2, :cond_4e

    .line 100
    const-string p0, "Invalid data: can\'t parse CK!"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 104
    :cond_4e
    array-length v2, v2

    add-int/2addr v2, v4

    add-int/2addr v1, v2

    .line 105
    invoke-direct {p0, v1, p1}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->parseTag(I[B)[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->mIk:[B

    if-nez p1, :cond_5f

    .line 107
    const-string p0, "Invalid data: can\'t parse IK!"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 110
    :cond_5f
    iput-boolean v4, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->mValid:Z

    return-void

    :cond_62
    const/16 v3, -0x24

    if-ne v1, v3, :cond_77

    .line 114
    invoke-direct {p0, v4, p1}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->parseTag(I[B)[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->mAuts:[B

    if-nez p1, :cond_74

    .line 116
    const-string p0, "Invalid data: can\'t parse AUTS!"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 119
    :cond_74
    iput-boolean v4, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->mValid:Z

    return-void

    .line 121
    :cond_77
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Not a valid tag, tag="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-byte p1, p1, v2

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 79
    :catch_8b
    const-string p0, "Response is not a valid base-64 content"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private parseTag(I[B)[B
    .registers 7

    .line 129
    array-length p0, p2

    const/4 v0, 0x0

    const-string v1, "ServiceEntitlement"

    if-lt p1, p0, :cond_c

    .line 130
    const-string p0, "No length byte!"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 133
    :cond_c
    aget-byte p0, p2, p1

    and-int/lit16 p0, p0, 0xff

    add-int v2, p1, p0

    .line 134
    array-length v3, p2

    if-lt v2, v3, :cond_1b

    .line 135
    const-string p0, "Invalid data length!"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_1b
    add-int/lit8 p1, p1, 0x1

    .line 139
    new-array v0, p0, [B

    const/4 v1, 0x0

    .line 140
    invoke-static {p2, p1, v0, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method


# virtual methods
.method public getAuts()[B
    .registers 1

    .line 178
    iget-object p0, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->mAuts:[B

    return-object p0
.end method

.method public getCk()[B
    .registers 1

    .line 162
    iget-object p0, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->mCk:[B

    return-object p0
.end method

.method public getIk()[B
    .registers 1

    .line 170
    iget-object p0, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->mIk:[B

    return-object p0
.end method

.method public getRes()[B
    .registers 1

    .line 154
    iget-object p0, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaSecurityContext;->mRes:[B

    return-object p0
.end method
