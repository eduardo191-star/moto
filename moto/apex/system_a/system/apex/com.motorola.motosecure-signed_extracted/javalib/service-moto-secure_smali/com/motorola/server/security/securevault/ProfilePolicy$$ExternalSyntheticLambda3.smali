.class public final synthetic Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/content/pm/UserInfo;


# direct methods
.method public synthetic constructor <init>(Landroid/content/pm/UserInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda3;->f$0:Landroid/content/pm/UserInfo;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda3;->f$0:Landroid/content/pm/UserInfo;

    check-cast p1, Lcom/motorola/server/security/securevault/BasePolicy;

    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/ProfilePolicy;->$r8$lambda$h-kaREisdg1m1N8-gvMy3eIMcRo(Landroid/content/pm/UserInfo;Lcom/motorola/server/security/securevault/BasePolicy;)V

    return-void
.end method
