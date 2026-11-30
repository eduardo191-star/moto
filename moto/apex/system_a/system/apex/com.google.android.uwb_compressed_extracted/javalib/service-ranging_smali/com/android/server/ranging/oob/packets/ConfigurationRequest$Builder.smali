.class public final Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;
.super Lcom/android/server/ranging/oob/packets/OobMessage$ConfigurationRequestBuilder;
.source "ConfigurationRequest.java"


# instance fields
.field protected configs:[Lcom/android/server/ranging/oob/packets/Configuration;

.field protected technologiesToConfigure:Lcom/android/server/ranging/oob/packets/TechnologySet;

.field protected technologiesToStart:Lcom/android/server/ranging/oob/packets/TechnologySet;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 134
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/OobMessage$ConfigurationRequestBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/ranging/oob/packets/ConfigurationRequest;
    .registers 3

    .line 142
    new-instance v0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;-><init>(Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;Lcom/android/server/ranging/oob/packets/ConfigurationRequest-IA;)V

    return-object v0
.end method

.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/OobMessage;
    .registers 1

    .line 128
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->build()Lcom/android/server/ranging/oob/packets/ConfigurationRequest;

    move-result-object p0

    return-object p0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method protected bridge synthetic self()Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
    .registers 1

    .line 128
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->self()Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setConfigs([Lcom/android/server/ranging/oob/packets/Configuration;)Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;
    .registers 2

    .line 156
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->configs:[Lcom/android/server/ranging/oob/packets/Configuration;

    .line 157
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->self()Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setTechnologiesToConfigure(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;
    .registers 2

    .line 146
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->technologiesToConfigure:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 147
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->self()Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setTechnologiesToStart(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;
    .registers 2

    .line 151
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->technologiesToStart:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 152
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->self()Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setVersion(Lcom/android/server/ranging/oob/packets/Version;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
    .registers 2

    .line 128
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/OobMessage$ConfigurationRequestBuilder;->setVersion(Lcom/android/server/ranging/oob/packets/Version;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p0

    return-object p0
.end method
