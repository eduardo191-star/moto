.class public final synthetic Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

.field public final synthetic f$1:Lcom/android/server/ranging/RangingTechnology;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/RangingTechnology;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iput-object p2, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda14;->f$1:Lcom/android/server/ranging/RangingTechnology;

    iput p3, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda14;->f$2:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iget-object v1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda14;->f$1:Lcom/android/server/ranging/RangingTechnology;

    iget p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda14;->f$2:I

    check-cast p1, Landroid/ranging/RangingDevice;

    invoke-static {v0, v1, p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->$r8$lambda$BVzVHcJAOT3285y4nPA5hLW-Ckk(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/RangingTechnology;ILandroid/ranging/RangingDevice;)V

    return-void
.end method
