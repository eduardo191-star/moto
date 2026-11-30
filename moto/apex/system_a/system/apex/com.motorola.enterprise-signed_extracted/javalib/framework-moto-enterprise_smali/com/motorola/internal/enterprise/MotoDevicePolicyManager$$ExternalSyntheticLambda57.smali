.class public final synthetic Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda57;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/internal/enterprise/invoker/Callable;


# instance fields
.field public final synthetic blacklist f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

.field public final synthetic blacklist f$1:I


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda57;->f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    iput p2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda57;->f$1:I

    return-void
.end method


# virtual methods
.method public final blacklist call()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda57;->f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    iget p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda57;->f$1:I

    invoke-static {v0, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->$r8$lambda$8CY9ftFnHXKdUneotYTB1HJ6P9Y(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
