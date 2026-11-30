.class public final synthetic Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/android/enterprise/managers/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda8;->f$0:Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;

    iput-object p2, p0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda8;->f$0:Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;

    iget-object v1, p0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->$r8$lambda$oyqsmg3nQS-uSnNmjRC406gb4hU(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
