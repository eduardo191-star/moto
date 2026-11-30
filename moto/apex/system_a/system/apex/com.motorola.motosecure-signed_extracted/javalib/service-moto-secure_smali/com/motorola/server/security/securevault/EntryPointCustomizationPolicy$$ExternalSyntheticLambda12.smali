.class public final synthetic Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

.field public final synthetic f$1:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;Landroid/net/Uri;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda12;->f$0:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    iput-object p2, p0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda12;->f$1:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda12;->f$0:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    iget-object p0, p0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda12;->f$1:Landroid/net/Uri;

    invoke-static {v0, p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->$r8$lambda$J_50q0lR29A3eomhPROGSWHDFfc(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;Landroid/net/Uri;)V

    return-void
.end method
