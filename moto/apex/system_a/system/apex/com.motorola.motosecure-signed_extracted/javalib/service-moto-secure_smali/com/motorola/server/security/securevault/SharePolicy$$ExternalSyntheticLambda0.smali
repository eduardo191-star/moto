.class public final synthetic Lcom/motorola/server/security/securevault/SharePolicy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/SharePolicy;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/content/Intent;

.field public final synthetic f$3:J

.field public final synthetic f$4:I

.field public final synthetic f$5:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/SharePolicy;ILandroid/content/Intent;JILjava/util/List;)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/SharePolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/SharePolicy;

    iput p2, p0, Lcom/motorola/server/security/securevault/SharePolicy$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/motorola/server/security/securevault/SharePolicy$$ExternalSyntheticLambda0;->f$2:Landroid/content/Intent;

    iput-wide p4, p0, Lcom/motorola/server/security/securevault/SharePolicy$$ExternalSyntheticLambda0;->f$3:J

    iput p6, p0, Lcom/motorola/server/security/securevault/SharePolicy$$ExternalSyntheticLambda0;->f$4:I

    iput-object p7, p0, Lcom/motorola/server/security/securevault/SharePolicy$$ExternalSyntheticLambda0;->f$5:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/SharePolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/SharePolicy;

    iget v1, p0, Lcom/motorola/server/security/securevault/SharePolicy$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/motorola/server/security/securevault/SharePolicy$$ExternalSyntheticLambda0;->f$2:Landroid/content/Intent;

    iget-wide v3, p0, Lcom/motorola/server/security/securevault/SharePolicy$$ExternalSyntheticLambda0;->f$3:J

    iget v5, p0, Lcom/motorola/server/security/securevault/SharePolicy$$ExternalSyntheticLambda0;->f$4:I

    iget-object v6, p0, Lcom/motorola/server/security/securevault/SharePolicy$$ExternalSyntheticLambda0;->f$5:Ljava/util/List;

    invoke-static/range {v0 .. v6}, Lcom/motorola/server/security/securevault/SharePolicy;->$r8$lambda$uKh-gAr4f0AQ5ip82AOPW5OvZpo(Lcom/motorola/server/security/securevault/SharePolicy;ILandroid/content/Intent;JILjava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
