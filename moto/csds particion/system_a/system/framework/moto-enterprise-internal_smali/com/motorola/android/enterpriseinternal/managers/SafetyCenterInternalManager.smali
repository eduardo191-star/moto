.class public Lcom/motorola/android/enterpriseinternal/managers/SafetyCenterInternalManager;
.super Lcom/motorola/android/enterpriseinternal/managers/BaseInternalManager;
.source "SafetyCenterInternalManager.java"


# instance fields
.field private final mSafetyCenterManager:Landroid/safetycenter/SafetyCenterManager;


# direct methods
.method public static synthetic $r8$lambda$e0xXiPecIqNLt-8YwOfMCsiBOq0(Lcom/motorola/android/enterpriseinternal/managers/SafetyCenterInternalManager;)Ljava/lang/Boolean;
    .registers 1

    invoke-direct {p0}, Lcom/motorola/android/enterpriseinternal/managers/SafetyCenterInternalManager;->lambda$isSafetyCenterEnabled$0()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 19
    invoke-direct {p0}, Lcom/motorola/android/enterpriseinternal/managers/BaseInternalManager;-><init>()V

    .line 20
    const-class v0, Landroid/safetycenter/SafetyCenterManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/safetycenter/SafetyCenterManager;

    iput-object v0, p0, Lcom/motorola/android/enterpriseinternal/managers/SafetyCenterInternalManager;->mSafetyCenterManager:Landroid/safetycenter/SafetyCenterManager;

    .line 21
    return-void
.end method

.method private synthetic lambda$isSafetyCenterEnabled$0()Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lcom/motorola/android/enterpriseinternal/managers/SafetyCenterInternalManager;->mSafetyCenterManager:Landroid/safetycenter/SafetyCenterManager;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/motorola/android/enterpriseinternal/managers/SafetyCenterInternalManager;->mSafetyCenterManager:Landroid/safetycenter/SafetyCenterManager;

    invoke-virtual {v0}, Landroid/safetycenter/SafetyCenterManager;->isSafetyCenterEnabled()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public isSafetyCenterEnabled()Z
    .registers 3

    .line 32
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v1, Lcom/motorola/android/enterpriseinternal/managers/SafetyCenterInternalManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/motorola/android/enterpriseinternal/managers/SafetyCenterInternalManager$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/android/enterpriseinternal/managers/SafetyCenterInternalManager;)V

    invoke-static {v1}, Lcom/motorola/android/enterpriseinternal/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
