.class final Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallbackImpl;
.super Lcom/tms/nfc/IM1RawDataModeCallback$Stub;
.source "TmsNfcAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tms/nfc/TmsNfcAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "M1RawDataModeCallbackImpl"
.end annotation


# instance fields
.field private final mCallback:Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallback;


# direct methods
.method public constructor <init>(Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallback;)V
    .registers 2
    .param p1, "mCallback"    # Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallback;

    .line 647
    invoke-direct {p0}, Lcom/tms/nfc/IM1RawDataModeCallback$Stub;-><init>()V

    .line 648
    iput-object p1, p0, Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallbackImpl;->mCallback:Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallback;

    .line 649
    return-void
.end method


# virtual methods
.method public onM1RawDataModeAuthResult(I)V
    .registers 3
    .param p1, "authStatus"    # I

    .line 652
    iget-object v0, p0, Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallbackImpl;->mCallback:Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallback;

    if-eqz v0, :cond_9

    .line 653
    iget-object v0, p0, Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallbackImpl;->mCallback:Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallback;

    invoke-interface {v0, p1}, Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallback;->onM1RawDataModeAuthResult(I)V

    .line 655
    :cond_9
    return-void
.end method
