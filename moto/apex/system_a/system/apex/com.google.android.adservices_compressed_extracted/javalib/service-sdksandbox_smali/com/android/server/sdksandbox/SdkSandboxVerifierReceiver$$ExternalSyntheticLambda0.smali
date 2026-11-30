.class public final synthetic Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/content/pm/PackageInfo;

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;Ljava/lang/String;Landroid/content/pm/PackageInfo;ILandroid/content/Context;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;

    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$$ExternalSyntheticLambda0;->f$2:Landroid/content/pm/PackageInfo;

    iput p4, p0, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$$ExternalSyntheticLambda0;->f$3:I

    iput-object p5, p0, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$$ExternalSyntheticLambda0;->f$4:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;

    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$$ExternalSyntheticLambda0;->f$2:Landroid/content/pm/PackageInfo;

    iget v3, p0, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$$ExternalSyntheticLambda0;->f$3:I

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$$ExternalSyntheticLambda0;->f$4:Landroid/content/Context;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;->$r8$lambda$Lgo4idSAesiRA8aXOoU4BeAZ69Y(Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;Ljava/lang/String;Landroid/content/pm/PackageInfo;ILandroid/content/Context;)V

    return-void
.end method
