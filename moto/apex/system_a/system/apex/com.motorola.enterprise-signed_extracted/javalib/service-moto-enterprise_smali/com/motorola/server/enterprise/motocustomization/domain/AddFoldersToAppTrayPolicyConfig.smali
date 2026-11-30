.class public Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;
.super Ljava/lang/Object;
.source "AddFoldersToAppTrayPolicyConfig.java"

# interfaces
.implements Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;


# instance fields
.field private final mFoldersBundleArray:[Landroid/os/Bundle;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>([Landroid/os/Bundle;)V
    .registers 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;->mFoldersBundleArray:[Landroid/os/Bundle;

    return-void
.end method

.method static fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;
    .registers 2

    .line 25
    invoke-static {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;

    move-result-object p0

    .line 26
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->dequeue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/os/Bundle;

    .line 28
    new-instance v0, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;-><init>([Landroid/os/Bundle;)V

    return-object v0
.end method


# virtual methods
.method public getFoldersBundle()[Landroid/os/Bundle;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;->mFoldersBundleArray:[Landroid/os/Bundle;

    return-object p0
.end method
