.class public final synthetic Lcom/android/server/art/prereboot/PreRebootGlobalInjector$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/os/CancellationSignal$OnCancelListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/IArtdCancellationSignal;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/IArtdCancellationSignal;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/prereboot/PreRebootGlobalInjector$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/art/IArtdCancellationSignal;

    return-void
.end method


# virtual methods
.method public final onCancel()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootGlobalInjector$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/art/IArtdCancellationSignal;

    invoke-static {p0}, Lcom/android/server/art/prereboot/PreRebootGlobalInjector;->$r8$lambda$HyYRtWp7ZrmvmabTbToEGwJ9r0I(Lcom/android/server/art/IArtdCancellationSignal;)V

    return-void
.end method
