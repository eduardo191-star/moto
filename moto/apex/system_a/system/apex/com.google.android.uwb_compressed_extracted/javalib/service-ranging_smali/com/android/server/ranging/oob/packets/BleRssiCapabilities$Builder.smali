.class public final Lcom/android/server/ranging/oob/packets/BleRssiCapabilities$Builder;
.super Lcom/android/server/ranging/oob/packets/Capabilities$BleRssiCapabilitiesBuilder;
.source "BleRssiCapabilities.java"


# instance fields
.field protected address:[B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 90
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Capabilities$BleRssiCapabilitiesBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/ranging/oob/packets/BleRssiCapabilities;
    .registers 3

    .line 98
    new-instance v0, Lcom/android/server/ranging/oob/packets/BleRssiCapabilities;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/BleRssiCapabilities;-><init>(Lcom/android/server/ranging/oob/packets/BleRssiCapabilities$Builder;Lcom/android/server/ranging/oob/packets/BleRssiCapabilities-IA;)V

    return-object v0
.end method

.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/Capabilities;
    .registers 1

    .line 86
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/BleRssiCapabilities$Builder;->build()Lcom/android/server/ranging/oob/packets/BleRssiCapabilities;

    move-result-object p0

    return-object p0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/BleRssiCapabilities$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setAddress([B)Lcom/android/server/ranging/oob/packets/BleRssiCapabilities$Builder;
    .registers 4

    .line 102
    array-length v0, p1

    const/4 v1, 0x6

    if-ne v0, v1, :cond_b

    .line 108
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/BleRssiCapabilities$Builder;->address:[B

    .line 109
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/BleRssiCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/BleRssiCapabilities$Builder;

    move-result-object p0

    return-object p0

    .line 105
    :cond_b
    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too long for field \'address\' with length 6"

    const-string v0, "Array "

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method
