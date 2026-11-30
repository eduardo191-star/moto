.class public final synthetic Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/Callable;


# instance fields
.field public final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda9;->f$0:I

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 1

    .line 0
    iget p0, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda9;->f$0:I

    invoke-static {p0}, Lcom/motorola/server/security/securevault/SecureVault;->$r8$lambda$YjFW4gBAbQSZRZ5c37iS3tNUP44(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
