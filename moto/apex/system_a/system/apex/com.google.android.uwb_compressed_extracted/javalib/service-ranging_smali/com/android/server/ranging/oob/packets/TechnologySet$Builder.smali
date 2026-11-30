.class public final Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;
.super Ljava/lang/Object;
.source "TechnologySet.java"


# instance fields
.field protected bleCs:Z

.field protected bleRssi:Z

.field protected uwb:Z

.field protected wifiNanRtt:Z

.field protected wifiPd:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/ranging/oob/packets/TechnologySet;
    .registers 3

    .line 145
    new-instance v0, Lcom/android/server/ranging/oob/packets/TechnologySet;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;-><init>(Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;Lcom/android/server/ranging/oob/packets/TechnologySet-IA;)V

    return-object v0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setBleCs(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;
    .registers 2

    .line 154
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->bleCs:Z

    .line 155
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->self()Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setBleRssi(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;
    .registers 2

    .line 164
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->bleRssi:Z

    .line 165
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->self()Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setUwb(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;
    .registers 2

    .line 149
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->uwb:Z

    .line 150
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->self()Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setWifiNanRtt(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;
    .registers 2

    .line 159
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->wifiNanRtt:Z

    .line 160
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->self()Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setWifiPd(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;
    .registers 2

    .line 169
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->wifiPd:Z

    .line 170
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->self()Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    move-result-object p0

    return-object p0
.end method
