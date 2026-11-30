.class public final synthetic Lcom/android/server/uwb/secure/FiRaSecureChannel$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/secure/FiRaSecureChannel;

.field public final synthetic f$1:Lcom/android/server/uwb/secure/iso7816/CommandApdu;

.field public final synthetic f$2:Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/secure/FiRaSecureChannel;Lcom/android/server/uwb/secure/iso7816/CommandApdu;Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/uwb/secure/FiRaSecureChannel;

    iput-object p2, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/uwb/secure/iso7816/CommandApdu;

    iput-object p3, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/uwb/secure/FiRaSecureChannel;

    iget-object v1, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/uwb/secure/iso7816/CommandApdu;

    iget-object p0, p0, Lcom/android/server/uwb/secure/FiRaSecureChannel$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;

    invoke-static {v0, v1, p0}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->$r8$lambda$IyZHs49SVg-8oTP56c5ElovaFDI(Lcom/android/server/uwb/secure/FiRaSecureChannel;Lcom/android/server/uwb/secure/iso7816/CommandApdu;Lcom/android/server/uwb/secure/FiRaSecureChannel$ExternalRequestCallback;)V

    return-void
.end method
