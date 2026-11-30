.class public final Lcom/android/server/ranging/oob/packets/UnknownCapabilities$Builder;
.super Lcom/android/server/ranging/oob/packets/Capabilities$UnconstrainedBuilder;
.source "UnknownCapabilities.java"


# instance fields
.field protected payload:[B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 87
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Capabilities$UnconstrainedBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/Capabilities;
    .registers 1

    .line 83
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UnknownCapabilities$Builder;->build()Lcom/android/server/ranging/oob/packets/UnknownCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/android/server/ranging/oob/packets/UnknownCapabilities;
    .registers 3

    .line 95
    new-instance v0, Lcom/android/server/ranging/oob/packets/UnknownCapabilities;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/UnknownCapabilities;-><init>(Lcom/android/server/ranging/oob/packets/UnknownCapabilities$Builder;Lcom/android/server/ranging/oob/packets/UnknownCapabilities-IA;)V

    return-object v0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/UnknownCapabilities$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setPayload([B)Lcom/android/server/ranging/oob/packets/UnknownCapabilities$Builder;
    .registers 4

    .line 99
    array-length v0, p1

    add-int/lit8 v0, v0, 0x2

    const/16 v1, 0xff

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_12

    .line 105
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/UnknownCapabilities$Builder;->payload:[B

    .line 106
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UnknownCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/UnknownCapabilities$Builder;

    move-result-object p0

    return-object p0

    .line 102
    :cond_12
    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for its _size_ or _count_ field with width 8"

    const-string v0, "Value "

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method
