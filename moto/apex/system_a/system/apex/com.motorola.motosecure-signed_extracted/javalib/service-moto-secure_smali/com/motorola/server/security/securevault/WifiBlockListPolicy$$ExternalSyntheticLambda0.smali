.class public final synthetic Lcom/motorola/server/security/securevault/WifiBlockListPolicy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/WifiBlockListPolicy;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/WifiBlockListPolicy;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/WifiBlockListPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/WifiBlockListPolicy;

    iput-boolean p2, p0, Lcom/motorola/server/security/securevault/WifiBlockListPolicy$$ExternalSyntheticLambda0;->f$1:Z

    return-void
.end method


# virtual methods
.method public final call()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/WifiBlockListPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/WifiBlockListPolicy;

    iget-boolean p0, p0, Lcom/motorola/server/security/securevault/WifiBlockListPolicy$$ExternalSyntheticLambda0;->f$1:Z

    invoke-static {v0, p0}, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->$r8$lambda$8sUbM0KR401FmIiUS1qO3lIG7GI(Lcom/motorola/server/security/securevault/WifiBlockListPolicy;Z)V

    return-void
.end method
