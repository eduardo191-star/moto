.class public final synthetic Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-static {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->$r8$lambda$1_NFKfj7pbCdDTeA_lxOBOk2Kc8(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    return-object p0
.end method
