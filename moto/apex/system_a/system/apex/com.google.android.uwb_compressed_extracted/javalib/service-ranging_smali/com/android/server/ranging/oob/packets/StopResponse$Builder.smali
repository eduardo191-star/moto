.class public final Lcom/android/server/ranging/oob/packets/StopResponse$Builder;
.super Lcom/android/server/ranging/oob/packets/OobMessage$StopResponseBuilder;
.source "StopResponse.java"


# instance fields
.field protected stoppedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 86
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/OobMessage$StopResponseBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/OobMessage;
    .registers 1

    .line 82
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/StopResponse$Builder;->build()Lcom/android/server/ranging/oob/packets/StopResponse;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/android/server/ranging/oob/packets/StopResponse;
    .registers 3

    .line 94
    new-instance v0, Lcom/android/server/ranging/oob/packets/StopResponse;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/StopResponse;-><init>(Lcom/android/server/ranging/oob/packets/StopResponse$Builder;Lcom/android/server/ranging/oob/packets/StopResponse-IA;)V

    return-object v0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/StopResponse$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setStoppedTechnologies(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/StopResponse$Builder;
    .registers 2

    .line 98
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/StopResponse$Builder;->stoppedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 99
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/StopResponse$Builder;->self()Lcom/android/server/ranging/oob/packets/StopResponse$Builder;

    move-result-object p0

    return-object p0
.end method
