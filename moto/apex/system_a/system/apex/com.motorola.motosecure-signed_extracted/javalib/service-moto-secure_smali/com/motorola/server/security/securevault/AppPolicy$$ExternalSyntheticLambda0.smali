.class public final synthetic Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/AppPolicy;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/AppPolicy;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/AppPolicy;

    iput-object p2, p0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final call()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/AppPolicy;

    iget-object p0, p0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    invoke-static {v0, p0}, Lcom/motorola/server/security/securevault/AppPolicy;->$r8$lambda$VPOZedYYN_v2n3Kf6eTCWWZzXPM(Lcom/motorola/server/security/securevault/AppPolicy;Ljava/util/List;)V

    return-void
.end method
