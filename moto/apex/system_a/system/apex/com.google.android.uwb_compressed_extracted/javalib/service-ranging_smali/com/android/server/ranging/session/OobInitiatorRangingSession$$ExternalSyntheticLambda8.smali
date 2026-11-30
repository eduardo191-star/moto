.class public final synthetic Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

.field public final synthetic f$1:Ljava/util/Map;

.field public final synthetic f$2:[B


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Ljava/util/Map;[B)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iput-object p2, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda8;->f$1:Ljava/util/Map;

    iput-object p3, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda8;->f$2:[B

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iget-object v1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda8;->f$1:Ljava/util/Map;

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda8;->f$2:[B

    check-cast p1, Landroid/ranging/RangingDevice;

    check-cast p2, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    invoke-static {v0, v1, p0, p1, p2}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->$r8$lambda$y1M0HKsqImEaCDQx7LcOQShtE74(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Ljava/util/Map;[BLandroid/ranging/RangingDevice;Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;)V

    return-void
.end method
