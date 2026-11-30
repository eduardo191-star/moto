.class public abstract Lcom/android/server/ranging/oob/packets/OobMessage$CapabilitiesRequestBuilder;
.super Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
.source "OobMessage.java"


# direct methods
.method protected constructor <init>()V
    .registers 2

    .line 145
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/OobMessage$Builder;-><init>()V

    .line 146
    sget-object v0, Lcom/android/server/ranging/oob/packets/MessageId;->CapabilitiesRequest:Lcom/android/server/ranging/oob/packets/MessageId$CapabilitiesRequest;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/OobMessage$Builder;->id:Lcom/android/server/ranging/oob/packets/MessageId;

    return-void
.end method


# virtual methods
.method public setVersion(Lcom/android/server/ranging/oob/packets/Version;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
    .registers 2

    .line 150
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/OobMessage$Builder;->version:Lcom/android/server/ranging/oob/packets/Version;

    .line 151
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/OobMessage$Builder;->self()Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p0

    return-object p0
.end method
