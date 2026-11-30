.class public final synthetic Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$ExceptionAwareSupplier;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda9;->f$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda9;->f$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;->isSimCardsRestrictionEnabled()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
