.class public final synthetic Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$ExceptionAwareSupplier;


# instance fields
.field public final synthetic f$0:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda27;->f$0:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda27;->f$0:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUserDisallowedToChangeLockScreen()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
