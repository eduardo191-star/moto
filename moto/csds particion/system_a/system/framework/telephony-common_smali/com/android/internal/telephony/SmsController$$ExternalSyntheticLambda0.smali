.class public final synthetic Lcom/android/internal/telephony/SmsController$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntPredicate;


# instance fields
.field public final synthetic blacklist f$0:Landroid/os/UserHandle;


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/os/UserHandle;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/SmsController$$ExternalSyntheticLambda0;->f$0:Landroid/os/UserHandle;

    return-void
.end method


# virtual methods
.method public final whitelist test-api test(I)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/SmsController$$ExternalSyntheticLambda0;->f$0:Landroid/os/UserHandle;

    invoke-static {p0, p1}, Lcom/android/internal/telephony/SmsController;->$r8$lambda$ugbHX33bhcs_Z0UsfLLRdAdXOSQ(Landroid/os/UserHandle;I)Z

    move-result p0

    return p0
.end method
