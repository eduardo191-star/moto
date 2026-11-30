.class public final synthetic Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/ProfilePolicy;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/ProfilePolicy;ILcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda4;->f$0:Lcom/motorola/server/security/securevault/ProfilePolicy;

    iput p2, p0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda4;->f$1:I

    iput-object p3, p0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda4;->f$2:Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;

    return-void
.end method


# virtual methods
.method public final call()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda4;->f$0:Lcom/motorola/server/security/securevault/ProfilePolicy;

    iget v1, p0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda4;->f$1:I

    iget-object p0, p0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda4;->f$2:Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;

    invoke-static {v0, v1, p0}, Lcom/motorola/server/security/securevault/ProfilePolicy;->$r8$lambda$xT1SZzW6ReEqaunJ51_8jRTYPaA(Lcom/motorola/server/security/securevault/ProfilePolicy;ILcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;)V

    return-void
.end method
