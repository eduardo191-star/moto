.class public Lcom/mediatek/networkpolicyservice/NetworkPolicyService;
.super Lcom/android/server/SystemService;
.source "NetworkPolicyService.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "NetworkPolicyService"

.field private static sNPSImpl:Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;


# instance fields
.field private mNPServiceImpl:Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 57
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 58
    new-instance v0, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;

    invoke-direct {v0, p1}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyService;->mNPServiceImpl:Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;

    .line 59
    iget-object v0, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyService;->mNPServiceImpl:Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;

    sput-object v0, Lcom/mediatek/networkpolicyservice/NetworkPolicyService;->sNPSImpl:Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;

    .line 60
    return-void
.end method

.method public static getNPSServiceImpl()Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;
    .registers 1

    .line 93
    sget-object v0, Lcom/mediatek/networkpolicyservice/NetworkPolicyService;->sNPSImpl:Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;

    return-object v0
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 4
    .param p1, "phase"    # I

    .line 79
    const/16 v0, 0x1f4

    if-ne p1, v0, :cond_b

    .line 80
    const-string v0, "NetworkPolicyService"

    const-string v1, "JXNPS: onBootPhase NetworkPolicyService."

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    :cond_b
    return-void
.end method

.method public onStart()V
    .registers 3

    .line 68
    const-string v0, "NetworkPolicyService"

    const-string v1, "JXNPS: Start NetworkPolicyService."

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    const-string v0, "JXNetworkPolicyService"

    iget-object v1, p0, Lcom/mediatek/networkpolicyservice/NetworkPolicyService;->mNPServiceImpl:Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/networkpolicyservice/NetworkPolicyService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 70
    return-void
.end method
