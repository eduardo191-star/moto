.class public final synthetic Lcom/motorola/server/security/securevault/InvisiblePatternPolicy$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;

    invoke-static {p0}, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;->$r8$lambda$_g-6WIZwGbKf_IGdFWUiE5Jl5l8(Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
