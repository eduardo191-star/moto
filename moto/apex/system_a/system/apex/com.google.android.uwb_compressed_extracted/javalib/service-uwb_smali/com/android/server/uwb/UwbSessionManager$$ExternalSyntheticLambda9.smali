.class public final synthetic Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbSessionManager;

.field public final synthetic f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

.field public final synthetic f$2:Landroid/uwb/UwbAddress;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/uwb/UwbSessionManager;

    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda9;->f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iput-object p3, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda9;->f$2:Landroid/uwb/UwbAddress;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/uwb/UwbSessionManager;

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda9;->f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda9;->f$2:Landroid/uwb/UwbAddress;

    check-cast p1, Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;

    invoke-static {v0, v1, p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->$r8$lambda$YoyKovdC9fBF9tBenPnd-3FHiWc(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;)V

    return-void
.end method
