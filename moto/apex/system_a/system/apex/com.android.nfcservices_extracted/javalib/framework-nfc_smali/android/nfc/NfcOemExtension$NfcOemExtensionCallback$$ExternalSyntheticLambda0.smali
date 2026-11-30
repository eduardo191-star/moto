.class public final synthetic Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;

.field public final synthetic blacklist f$1:Z

.field public final synthetic blacklist f$2:Landroid/nfc/Tag;


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;ZLandroid/nfc/Tag;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback$$ExternalSyntheticLambda0;->f$0:Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;

    iput-boolean p2, p0, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback$$ExternalSyntheticLambda0;->f$1:Z

    iput-object p3, p0, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback$$ExternalSyntheticLambda0;->f$2:Landroid/nfc/Tag;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback$$ExternalSyntheticLambda0;->f$0:Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;

    iget-boolean v1, p0, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback$$ExternalSyntheticLambda0;->f$1:Z

    iget-object v2, p0, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback$$ExternalSyntheticLambda0;->f$2:Landroid/nfc/Tag;

    invoke-static {v0, v1, v2}, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;->$r8$lambda$Mw1XwGWwkcpYlVb8Kxs2SfXYX8E(Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;ZLandroid/nfc/Tag;)V

    return-void
.end method
