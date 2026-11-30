.class public final synthetic Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda76;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/internal/enterprise/invoker/Callable;


# instance fields
.field public final synthetic blacklist f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda76;->f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    return-void
.end method


# virtual methods
.method public final blacklist call()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda76;->f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    invoke-static {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->$r8$lambda$Gx2B9ChEi8e-DqX1AJM2Zqy8nbE(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
