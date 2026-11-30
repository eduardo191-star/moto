.class public final Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;
.super Lcom/android/server/ranging/oob/packets/Configuration$BleRssiConfigurationBuilder;
.source "BleRssiConfiguration.java"


# instance fields
.field protected address:[B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 91
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Configuration$BleRssiConfigurationBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;
    .registers 3

    .line 99
    new-instance v0, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;-><init>(Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;Lcom/android/server/ranging/oob/packets/BleRssiConfiguration-IA;)V

    return-object v0
.end method

.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 1

    .line 87
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;->build()Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setAddress([B)Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;
    .registers 4

    .line 103
    array-length v0, p1

    const/4 v1, 0x6

    if-ne v0, v1, :cond_b

    .line 109
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;->address:[B

    .line 110
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;

    move-result-object p0

    return-object p0

    .line 106
    :cond_b
    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too long for field \'address\' with length 6"

    const-string v0, "Array "

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method
