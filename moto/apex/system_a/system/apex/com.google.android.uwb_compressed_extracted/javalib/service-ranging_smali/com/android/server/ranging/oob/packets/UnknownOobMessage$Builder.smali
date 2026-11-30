.class public final Lcom/android/server/ranging/oob/packets/UnknownOobMessage$Builder;
.super Lcom/android/server/ranging/oob/packets/OobMessage$UnconstrainedBuilder;
.source "UnknownOobMessage.java"


# instance fields
.field protected payload:[B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 87
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/OobMessage$UnconstrainedBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/OobMessage;
    .registers 1

    .line 83
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UnknownOobMessage$Builder;->build()Lcom/android/server/ranging/oob/packets/UnknownOobMessage;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/android/server/ranging/oob/packets/UnknownOobMessage;
    .registers 3

    .line 95
    new-instance v0, Lcom/android/server/ranging/oob/packets/UnknownOobMessage;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/UnknownOobMessage;-><init>(Lcom/android/server/ranging/oob/packets/UnknownOobMessage$Builder;Lcom/android/server/ranging/oob/packets/UnknownOobMessage-IA;)V

    return-object v0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/UnknownOobMessage$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setPayload([B)Lcom/android/server/ranging/oob/packets/UnknownOobMessage$Builder;
    .registers 2

    .line 99
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/UnknownOobMessage$Builder;->payload:[B

    .line 100
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UnknownOobMessage$Builder;->self()Lcom/android/server/ranging/oob/packets/UnknownOobMessage$Builder;

    move-result-object p0

    return-object p0
.end method
