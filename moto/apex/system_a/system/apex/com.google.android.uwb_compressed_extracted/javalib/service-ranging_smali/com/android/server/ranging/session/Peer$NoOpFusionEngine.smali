.class Lcom/android/server/ranging/session/Peer$NoOpFusionEngine;
.super Lcom/android/server/ranging/fusion/FusionEngine;
.source "Peer.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/ranging/session/Peer;


# direct methods
.method constructor <init>(Lcom/android/server/ranging/session/Peer;)V
    .registers 2

    .line 154
    iput-object p1, p0, Lcom/android/server/ranging/session/Peer$NoOpFusionEngine;->this$0:Lcom/android/server/ranging/session/Peer;

    .line 155
    new-instance p1, Lcom/android/server/ranging/fusion/DataFusers$PassthroughDataFuser;

    invoke-direct {p1}, Lcom/android/server/ranging/fusion/DataFusers$PassthroughDataFuser;-><init>()V

    invoke-direct {p0, p1}, Lcom/android/server/ranging/fusion/FusionEngine;-><init>(Lcom/android/server/ranging/fusion/FusionEngine$DataFuser;)V

    return-void
.end method


# virtual methods
.method public addDataSource(Lcom/android/server/ranging/RangingTechnology;)V
    .registers 2

    .line 0
    return-void
.end method

.method protected getDataSources()Ljava/util/Set;
    .registers 1

    .line 159
    iget-object p0, p0, Lcom/android/server/ranging/session/Peer$NoOpFusionEngine;->this$0:Lcom/android/server/ranging/session/Peer;

    invoke-virtual {p0}, Lcom/android/server/ranging/session/Peer;->getActiveTechnologies()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public removeDataSource(Lcom/android/server/ranging/RangingTechnology;)V
    .registers 2

    .line 0
    return-void
.end method
