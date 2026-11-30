.class public final synthetic Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;

    iput-object p2, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;

    iget-object p0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    invoke-static {v0, p0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->$r8$lambda$bn_-qOEN5DEGZEK-ZmB3ATFvG28(Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;Ljava/util/List;)V

    return-void
.end method
