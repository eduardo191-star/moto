.class public final synthetic Lcom/motorola/server/security/securevault/FingerprintPolicy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/FingerprintPolicy;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/FingerprintPolicy;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/FingerprintPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/FingerprintPolicy;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/FingerprintPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/FingerprintPolicy;

    invoke-static {p0}, Lcom/motorola/server/security/securevault/FingerprintPolicy;->$r8$lambda$a7GpeOUhqCQFiCF1RD3vQW2FF4E(Lcom/motorola/server/security/securevault/FingerprintPolicy;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
