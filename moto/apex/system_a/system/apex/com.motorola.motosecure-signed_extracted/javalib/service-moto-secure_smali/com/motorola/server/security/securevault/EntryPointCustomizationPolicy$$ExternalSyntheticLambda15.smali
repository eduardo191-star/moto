.class public final synthetic Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda15;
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

    iput-object p1, p0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda15;->f$0:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda15;->f$0:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-static {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->$r8$lambda$uglkmmcPL2TWBdJ3xo5wyQoTUdU(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
