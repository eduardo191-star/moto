.class public abstract Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;
.super Ljava/lang/Object;
.source "EnterpriseSingletons.java"


# direct methods
.method public static getEnterprisePolicyChangeNotifier()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;
    .registers 1

    .line 14
    invoke-static {}, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeBroadcast;->getInstance()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;

    move-result-object v0

    return-object v0
.end method

.method public static getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;
    .registers 1

    .line 18
    invoke-static {}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getInstance()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v0

    return-object v0
.end method
