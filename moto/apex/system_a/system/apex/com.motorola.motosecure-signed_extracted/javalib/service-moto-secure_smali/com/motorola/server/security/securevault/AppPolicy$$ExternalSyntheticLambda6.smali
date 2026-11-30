.class public final synthetic Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableContext;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/AppPolicy;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/AppPolicy;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda6;->f$0:Lcom/motorola/server/security/securevault/AppPolicy;

    return-void
.end method


# virtual methods
.method public final call(Landroid/content/Context;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda6;->f$0:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->$r8$lambda$39bCK4YnU1sHpGNCEhk3jUgCYMI(Lcom/motorola/server/security/securevault/AppPolicy;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
