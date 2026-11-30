.class public final synthetic Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;J)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;

    iput-wide p2, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda0;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;

    iget-wide v1, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda0;->f$1:J

    invoke-static {v0, v1, v2}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->$r8$lambda$FZcu8H09avUOU6iXO8T2VdRrPwk(Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;J)V

    return-void
.end method
