.class public final synthetic Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/UsbPolicy;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/UsbPolicy;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/server/security/securevault/UsbPolicy;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/server/security/securevault/UsbPolicy;

    invoke-static {p0}, Lcom/motorola/server/security/securevault/UsbPolicy;->$r8$lambda$Y2xqJVR9mRR16qgXKvxSRRL7fao(Lcom/motorola/server/security/securevault/UsbPolicy;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
