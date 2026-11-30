.class public final synthetic Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda9;->f$0:Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager$$ExternalSyntheticLambda9;->f$0:Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;

    invoke-static {v0}, Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;->$r8$lambda$i8e8ec28ReW4C2LNsSXVChC55pQ(Lcom/motorola/android/enterpriseinternal/managers/SecureVaultInternalManager;)[Landroid/accounts/Account;

    move-result-object v0

    return-object v0
.end method
