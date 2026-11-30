.class public final synthetic Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/Map;

.field public final synthetic f$1:Landroid/ranging/RangingDevice;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Map;Landroid/ranging/RangingDevice;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda6;->f$0:Ljava/util/Map;

    iput-object p2, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda6;->f$1:Landroid/ranging/RangingDevice;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda6;->f$0:Ljava/util/Map;

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda6;->f$1:Landroid/ranging/RangingDevice;

    check-cast p1, Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->$r8$lambda$JVUl0tUzPWg7XNPGKWykJnj0q20(Ljava/util/Map;Landroid/ranging/RangingDevice;Lcom/android/server/ranging/RangingTechnology;)V

    return-void
.end method
