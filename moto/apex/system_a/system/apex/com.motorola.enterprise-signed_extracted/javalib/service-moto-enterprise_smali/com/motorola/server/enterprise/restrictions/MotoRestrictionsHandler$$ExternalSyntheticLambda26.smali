.class public final synthetic Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$ExceptionAwareSupplier;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda26;->f$0:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda26;->f$0:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-static {p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->$r8$lambda$CwDo7tdfshp3h4FLUiV6B7yNDIQ(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
