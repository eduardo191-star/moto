.class public final synthetic Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

.field public final synthetic f$1:Lcom/android/server/ranging/RangingTechnology;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/RangingTechnology;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda15;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iput-object p2, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda15;->f$1:Lcom/android/server/ranging/RangingTechnology;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda15;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda15;->f$1:Lcom/android/server/ranging/RangingTechnology;

    check-cast p1, Landroid/ranging/RangingDevice;

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->$r8$lambda$eNf7B0nQCf1aNt7zoQId3B47iV0(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/RangingTechnology;Landroid/ranging/RangingDevice;)V

    return-void
.end method
