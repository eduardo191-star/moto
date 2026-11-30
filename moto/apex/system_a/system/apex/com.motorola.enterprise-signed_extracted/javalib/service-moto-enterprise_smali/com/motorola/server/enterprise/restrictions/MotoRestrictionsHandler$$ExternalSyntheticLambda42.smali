.class public final synthetic Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$ExceptionAwareSupplier;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field public final synthetic f$1:Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda42;->f$0:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iput-object p2, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda42;->f$1:Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda42;->f$0:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object p0, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda42;->f$1:Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;

    invoke-static {v0, p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->$r8$lambda$t4M3gQw5CwwBvt_Djm7Uqf6P6sM(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
