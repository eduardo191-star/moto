.class public final synthetic Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic blacklist f$0:Ljava/util/Map;


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/util/Map;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda8;->f$0:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final whitelist test-api apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda8;->f$0:Ljava/util/Map;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {v0, p1}, Landroid/health/connect/HealthConnectManager;->lambda$isTrackingEnabled$6(Ljava/util/Map;Ljava/util/Map$Entry;)Ljava/lang/Class;

    move-result-object p1

    return-object p1
.end method
