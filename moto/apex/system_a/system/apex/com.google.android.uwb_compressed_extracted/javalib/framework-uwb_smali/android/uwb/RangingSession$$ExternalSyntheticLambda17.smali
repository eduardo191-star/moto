.class public final synthetic Landroid/uwb/RangingSession$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Landroid/uwb/RangingSession;

.field public final synthetic blacklist f$1:Landroid/uwb/LogicalLinkCreationParams;

.field public final synthetic blacklist f$2:I


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/uwb/RangingSession;Landroid/uwb/LogicalLinkCreationParams;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda17;->f$0:Landroid/uwb/RangingSession;

    iput-object p2, p0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda17;->f$1:Landroid/uwb/LogicalLinkCreationParams;

    iput p3, p0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda17;->f$2:I

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda17;->f$0:Landroid/uwb/RangingSession;

    iget-object v1, p0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda17;->f$1:Landroid/uwb/LogicalLinkCreationParams;

    iget v2, p0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda17;->f$2:I

    invoke-static {v0, v1, v2}, Landroid/uwb/RangingSession;->$r8$lambda$csY6VH1PBF2XLgBzvhEeGr-BysU(Landroid/uwb/RangingSession;Landroid/uwb/LogicalLinkCreationParams;I)V

    return-void
.end method
