.class public final Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;
.super Lcom/android/server/ranging/oob/packets/Configuration$BleCsConfigurationBuilder;
.source "BleCsConfiguration.java"


# instance fields
.field protected address:[B

.field protected securityLevel:B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 112
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Configuration$BleCsConfigurationBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/ranging/oob/packets/BleCsConfiguration;
    .registers 3

    .line 120
    new-instance v0, Lcom/android/server/ranging/oob/packets/BleCsConfiguration;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/BleCsConfiguration;-><init>(Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;Lcom/android/server/ranging/oob/packets/BleCsConfiguration-IA;)V

    return-object v0
.end method

.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 1

    .line 107
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;->build()Lcom/android/server/ranging/oob/packets/BleCsConfiguration;

    move-result-object p0

    return-object p0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setAddress([B)Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;
    .registers 4

    .line 138
    array-length v0, p1

    const/4 v1, 0x6

    if-ne v0, v1, :cond_b

    .line 144
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;->address:[B

    .line 145
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;

    move-result-object p0

    return-object p0

    .line 141
    :cond_b
    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too long for field \'address\' with length 6"

    const-string v0, "Array "

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setSecurityLevel(B)Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;
    .registers 4

    .line 125
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    .line 124
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 133
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;->securityLevel:B

    .line 134
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;

    move-result-object p0

    return-object p0

    .line 130
    :cond_16
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'securityLevel\' with width 8"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method
