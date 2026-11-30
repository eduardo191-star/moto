.class public final synthetic Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/android/enterprise/managers/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;

.field public final synthetic f$1:I

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;II)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;

    iput p2, p0, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda2;->f$1:I

    iput p3, p0, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda2;->f$2:I

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;

    iget v1, p0, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda2;->f$1:I

    iget v2, p0, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda2;->f$2:I

    invoke-static {v0, v1, v2}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;->$r8$lambda$RzYBL69_0Pji638FYzY5V1-X1qk(Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;II)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
