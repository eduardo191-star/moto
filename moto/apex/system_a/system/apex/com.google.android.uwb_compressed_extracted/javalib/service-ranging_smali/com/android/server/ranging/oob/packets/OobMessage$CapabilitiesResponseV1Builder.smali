.class public abstract Lcom/android/server/ranging/oob/packets/OobMessage$CapabilitiesResponseV1Builder;
.super Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
.source "OobMessage.java"


# direct methods
.method protected constructor <init>()V
    .registers 2

    .line 157
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/OobMessage$Builder;-><init>()V

    .line 158
    sget-object v0, Lcom/android/server/ranging/oob/packets/MessageId;->CapabilitiesResponse:Lcom/android/server/ranging/oob/packets/MessageId$CapabilitiesResponse;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/OobMessage$Builder;->id:Lcom/android/server/ranging/oob/packets/MessageId;

    .line 159
    sget-object v0, Lcom/android/server/ranging/oob/packets/Version;->V1:Lcom/android/server/ranging/oob/packets/Version$V1;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/OobMessage$Builder;->version:Lcom/android/server/ranging/oob/packets/Version;

    return-void
.end method
