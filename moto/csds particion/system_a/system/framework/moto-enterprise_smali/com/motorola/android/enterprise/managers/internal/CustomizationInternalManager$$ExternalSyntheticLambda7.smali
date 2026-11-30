.class public final synthetic Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/android/enterprise/managers/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;Landroid/net/Uri;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda7;->f$0:Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;

    iput-object p2, p0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda7;->f$1:Landroid/net/Uri;

    iput p3, p0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda7;->f$2:I

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda7;->f$0:Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;

    iget-object v1, p0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda7;->f$1:Landroid/net/Uri;

    iget v2, p0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda7;->f$2:I

    invoke-static {v0, v1, v2}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->$r8$lambda$SYFXUjPHNhgAzF41IdotGbouVhk(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;Landroid/net/Uri;I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
