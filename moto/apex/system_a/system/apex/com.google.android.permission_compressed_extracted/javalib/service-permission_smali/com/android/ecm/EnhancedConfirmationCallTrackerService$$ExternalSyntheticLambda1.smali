.class public final synthetic Lcom/android/ecm/EnhancedConfirmationCallTrackerService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/ecm/EnhancedConfirmationCallTrackerService;

.field public final synthetic f$1:Landroid/telecom/Call;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ecm/EnhancedConfirmationCallTrackerService;Landroid/telecom/Call;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/ecm/EnhancedConfirmationCallTrackerService$$ExternalSyntheticLambda1;->f$0:Lcom/android/ecm/EnhancedConfirmationCallTrackerService;

    iput-object p2, p0, Lcom/android/ecm/EnhancedConfirmationCallTrackerService$$ExternalSyntheticLambda1;->f$1:Landroid/telecom/Call;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationCallTrackerService$$ExternalSyntheticLambda1;->f$0:Lcom/android/ecm/EnhancedConfirmationCallTrackerService;

    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationCallTrackerService$$ExternalSyntheticLambda1;->f$1:Landroid/telecom/Call;

    invoke-static {v0, p0}, Lcom/android/ecm/EnhancedConfirmationCallTrackerService;->$r8$lambda$0hOjT1BX25G6oo6jKXfklfiZdHo(Lcom/android/ecm/EnhancedConfirmationCallTrackerService;Landroid/telecom/Call;)V

    return-void
.end method
