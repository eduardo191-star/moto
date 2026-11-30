.class Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;
.super Ljava/lang/Object;
.source "EnhancedConfirmationService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/ecm/EnhancedConfirmationService$CallTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TrackedCall"
.end annotation


# instance fields
.field public blockedDuringCall:Z

.field public callType:Ljava/lang/Integer;

.field public caller:Ljava/lang/String;

.field public ecmInteractionDuringCall:Z

.field public endTime:J

.field public incoming:Z

.field public startTime:J


# direct methods
.method constructor <init>(Lcom/android/ecm/EnhancedConfirmationService$CallTracker;Landroid/telecom/Call;)V
    .registers 5

    .line 629
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 615
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->startTime:J

    const-wide/16 v0, -0x1

    .line 617
    iput-wide v0, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->endTime:J

    const/4 v0, 0x0

    .line 621
    iput-boolean v0, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->blockedDuringCall:Z

    .line 623
    iput-boolean v0, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->ecmInteractionDuringCall:Z

    .line 630
    invoke-static {p2}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->-$$Nest$smgetPhoneNumber(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->caller:Ljava/lang/String;

    if-nez v1, :cond_20

    .line 632
    invoke-static {p2}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->-$$Nest$smgetDisplayName(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->caller:Ljava/lang/String;

    .line 634
    :cond_20
    invoke-static {p1, p2}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->-$$Nest$mgetCallType(Lcom/android/ecm/EnhancedConfirmationService$CallTracker;Landroid/telecom/Call;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->callType:Ljava/lang/Integer;

    .line 635
    invoke-virtual {p2}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telecom/Call$Details;->getCallDirection()I

    move-result p1

    if-nez p1, :cond_35

    const/4 v0, 0x1

    :cond_35
    iput-boolean v0, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->incoming:Z

    return-void
.end method


# virtual methods
.method public isFinished()Z
    .registers 5

    .line 626
    iget-wide v0, p0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker$TrackedCall;->endTime:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method
