.class public final synthetic Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableContextWithVoidReturn;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda4;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call(Landroid/content/Context;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda4;->f$0:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->$r8$lambda$0CdpgZlMAxzpr0nWP7e7u5peEIU(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method
