.class public Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;
.super Ljava/lang/Object;
.source "SetGridLayoutPolicyConfig.java"

# interfaces
.implements Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;


# instance fields
.field private final mGridName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;->mGridName:Ljava/lang/String;

    return-void
.end method

.method static fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;
    .registers 2

    .line 24
    invoke-static {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;

    move-result-object p0

    .line 25
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->dequeue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 27
    new-instance v0, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getGridName()Ljava/lang/String;
    .registers 1

    .line 31
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;->mGridName:Ljava/lang/String;

    return-object p0
.end method
