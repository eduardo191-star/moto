.class public final synthetic Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/UsbPolicy;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/UsbPolicy;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda3;->f$0:Lcom/motorola/server/security/securevault/UsbPolicy;

    iput-boolean p2, p0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda3;->f$1:Z

    return-void
.end method


# virtual methods
.method public final call()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda3;->f$0:Lcom/motorola/server/security/securevault/UsbPolicy;

    iget-boolean p0, p0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda3;->f$1:Z

    invoke-static {v0, p0}, Lcom/motorola/server/security/securevault/UsbPolicy;->$r8$lambda$j1nYfdd406mYth94LZOKrHYWbGE(Lcom/motorola/server/security/securevault/UsbPolicy;Z)V

    return-void
.end method
