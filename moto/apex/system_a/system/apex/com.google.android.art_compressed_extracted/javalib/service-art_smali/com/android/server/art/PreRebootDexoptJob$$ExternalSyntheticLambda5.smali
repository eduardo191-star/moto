.class public final synthetic Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/PreRebootDexoptJob;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Z

.field public final synthetic f$4:Landroid/os/CancellationSignal;

.field public final synthetic f$5:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/PreRebootDexoptJob;Ljava/lang/String;ZZLandroid/os/CancellationSignal;Ljava/lang/Runnable;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/art/PreRebootDexoptJob;

    iput-object p2, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda5;->f$2:Z

    iput-boolean p4, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda5;->f$3:Z

    iput-object p5, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda5;->f$4:Landroid/os/CancellationSignal;

    iput-object p6, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/art/PreRebootDexoptJob;

    iget-object v1, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda5;->f$2:Z

    iget-boolean v3, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda5;->f$3:Z

    iget-object v4, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda5;->f$4:Landroid/os/CancellationSignal;

    iget-object v5, p0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Runnable;

    invoke-static/range {v0 .. v5}, Lcom/android/server/art/PreRebootDexoptJob;->$r8$lambda$EeLyc6n1DsRgQvc16R81l_c76MA(Lcom/android/server/art/PreRebootDexoptJob;Ljava/lang/String;ZZLandroid/os/CancellationSignal;Ljava/lang/Runnable;)V

    return-void
.end method
