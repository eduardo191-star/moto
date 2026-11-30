.class public final synthetic Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Map;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda8;->f$0:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda8;->f$0:Ljava/util/Map;

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->$r8$lambda$9CPGx-q-ICX_WVyuRTkTgWgYjTk(Ljava/util/Map;Ljava/lang/String;)V

    return-void
.end method
