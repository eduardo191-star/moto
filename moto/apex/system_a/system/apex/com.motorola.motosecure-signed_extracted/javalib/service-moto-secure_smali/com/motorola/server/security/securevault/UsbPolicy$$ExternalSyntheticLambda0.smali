.class public final synthetic Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/UsbPolicy;

.field public final synthetic f$1:J

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/UsbPolicy;JZ)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/UsbPolicy;

    iput-wide p2, p0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda0;->f$1:J

    iput-boolean p4, p0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda0;->f$2:Z

    return-void
.end method


# virtual methods
.method public final call()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/UsbPolicy;

    iget-wide v1, p0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda0;->f$1:J

    iget-boolean p0, p0, Lcom/motorola/server/security/securevault/UsbPolicy$$ExternalSyntheticLambda0;->f$2:Z

    invoke-static {v0, v1, v2, p0}, Lcom/motorola/server/security/securevault/UsbPolicy;->$r8$lambda$sLxgFiv0QOZZHRyGoeNNTG9toxw(Lcom/motorola/server/security/securevault/UsbPolicy;JZ)V

    return-void
.end method
