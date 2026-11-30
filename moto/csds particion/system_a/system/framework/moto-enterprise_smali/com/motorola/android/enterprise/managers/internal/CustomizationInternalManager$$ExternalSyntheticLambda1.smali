.class public final synthetic Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/android/enterprise/managers/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;

.field public final synthetic f$1:[Landroid/os/Bundle;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;[Landroid/os/Bundle;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;

    iput-object p2, p0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda1;->f$1:[Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;

    iget-object v1, p0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda1;->f$1:[Landroid/os/Bundle;

    invoke-static {v0, v1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->$r8$lambda$NHX4G1rodQBsoFc8vzwlx0r8940(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;[Landroid/os/Bundle;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
