.class public final synthetic Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbSessionManager;

.field public final synthetic f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;

.field public final synthetic f$4:I

.field public final synthetic f$5:I

.field public final synthetic f$6:Ljava/util/List;

.field public final synthetic f$7:Ljava/nio/ByteBuffer;

.field public final synthetic f$8:Ljava/nio/ByteBuffer;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;IILjava/util/List;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V
    .registers 10

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/uwb/UwbSessionManager;

    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iput p3, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$2:I

    iput-object p4, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$3:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;

    iput p5, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$4:I

    iput p6, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$5:I

    iput-object p7, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$6:Ljava/util/List;

    iput-object p8, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$7:Ljava/nio/ByteBuffer;

    iput-object p9, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$8:Ljava/nio/ByteBuffer;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 10

    .line 0
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/uwb/UwbSessionManager;

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iget v2, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$2:I

    iget-object v3, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$3:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;

    iget v4, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$4:I

    iget v5, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$5:I

    iget-object v6, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$6:Ljava/util/List;

    iget-object v7, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$7:Ljava/nio/ByteBuffer;

    iget-object v8, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;->f$8:Ljava/nio/ByteBuffer;

    invoke-static/range {v0 .. v8}, Lcom/android/server/uwb/UwbSessionManager;->$r8$lambda$GKbRIDdxvPIdvmadUv3sIJ4fhFs(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;IILjava/util/List;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
