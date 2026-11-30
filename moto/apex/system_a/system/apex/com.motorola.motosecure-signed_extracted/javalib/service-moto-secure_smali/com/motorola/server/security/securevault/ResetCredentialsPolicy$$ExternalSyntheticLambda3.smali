.class public final synthetic Lcom/motorola/server/security/securevault/ResetCredentialsPolicy$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableContext;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;

.field public final synthetic f$1:[B


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;[B)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/ResetCredentialsPolicy$$ExternalSyntheticLambda3;->f$0:Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;

    iput-object p2, p0, Lcom/motorola/server/security/securevault/ResetCredentialsPolicy$$ExternalSyntheticLambda3;->f$1:[B

    return-void
.end method


# virtual methods
.method public final call(Landroid/content/Context;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/ResetCredentialsPolicy$$ExternalSyntheticLambda3;->f$0:Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;

    iget-object p0, p0, Lcom/motorola/server/security/securevault/ResetCredentialsPolicy$$ExternalSyntheticLambda3;->f$1:[B

    invoke-static {v0, p0, p1}, Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;->$r8$lambda$ATW0KP2Ic_B3N93IZtetEth2mDg(Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;[BLandroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
