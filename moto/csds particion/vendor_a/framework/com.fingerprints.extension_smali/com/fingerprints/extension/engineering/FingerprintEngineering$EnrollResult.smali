.class public Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollResult;
.super Lcom/fingerprints/extension/util/FpcError;
.source "FingerprintEngineering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/engineering/FingerprintEngineering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EnrollResult"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fingerprints/extension/engineering/FingerprintEngineering;


# direct methods
.method public constructor <init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;I)V
    .registers 3
    .param p1, "this$0"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering;
    .param p2, "value"    # I

    .line 103
    iput-object p1, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollResult;->this$0:Lcom/fingerprints/extension/engineering/FingerprintEngineering;

    .line 104
    invoke-direct {p0, p2}, Lcom/fingerprints/extension/util/FpcError;-><init>(I)V

    .line 105
    return-void
.end method


# virtual methods
.method public isAccepted()Z
    .registers 4

    .line 108
    invoke-virtual {p0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollResult;->isError()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 109
    return v1

    .line 111
    :cond_8
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$2;->$SwitchMap$com$fingerprints$extension$util$FpcError$Error:[I

    invoke-virtual {p0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollResult;->getExternalEnum()Lcom/fingerprints/extension/util/FpcError$Error;

    move-result-object v2

    invoke-virtual {v2}, Lcom/fingerprints/extension/util/FpcError$Error;->ordinal()I

    move-result v2

    aget v0, v0, v2

    packed-switch v0, :pswitch_data_1a

    .line 123
    const/4 v0, 0x1

    return v0

    .line 121
    :pswitch_19
    return v1

    :pswitch_data_1a
    .packed-switch 0x1
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
        :pswitch_19
    .end packed-switch
.end method

.method public isComplete()Z
    .registers 3

    .line 128
    invoke-virtual {p0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollResult;->getExternalEnum()Lcom/fingerprints/extension/util/FpcError$Error;

    move-result-object v0

    sget-object v1, Lcom/fingerprints/extension/util/FpcError$Error;->FPC_ERROR_NONE:Lcom/fingerprints/extension/util/FpcError$Error;

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method
