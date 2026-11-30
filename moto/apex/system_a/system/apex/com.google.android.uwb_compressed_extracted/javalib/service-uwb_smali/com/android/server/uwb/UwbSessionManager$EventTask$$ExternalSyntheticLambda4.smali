.class public final synthetic Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbSessionManager$EventTask;

.field public final synthetic f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;

.field public final synthetic f$4:Ljava/lang/Integer;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILcom/android/server/uwb/UwbSessionManager$SendDataInfo;Ljava/lang/Integer;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda4;->f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iput p3, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda4;->f$2:I

    iput-object p4, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda4;->f$3:Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;

    iput-object p5, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda4;->f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iget v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda4;->f$2:I

    iget-object v3, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda4;->f$3:Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Integer;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->$r8$lambda$eeAfatymXC5dBFdxjV-qHdf_4EY(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILcom/android/server/uwb/UwbSessionManager$SendDataInfo;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
