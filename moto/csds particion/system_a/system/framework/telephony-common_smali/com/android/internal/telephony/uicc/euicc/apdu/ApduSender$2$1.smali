.class Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2$1;
.super Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultCallback;
.source "ApduSender.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->onResult(Lcom/android/internal/telephony/uicc/IccIoResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultCallback<",
        "Lcom/android/internal/telephony/uicc/IccIoResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic blacklist this$1:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 219
    iput-object p1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2$1;->this$1:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;

    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/euicc/async/AsyncResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onResult(Lcom/android/internal/telephony/uicc/IccIoResult;)V
    .registers 10

    .line 222
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Full APDU response: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->-$$Nest$smlogv(Ljava/lang/String;)V

    .line 223
    iget v0, p1, Lcom/android/internal/telephony/uicc/IccIoResult;->sw1:I

    shl-int/lit8 v1, v0, 0x8

    iget v2, p1, Lcom/android/internal/telephony/uicc/IccIoResult;->sw2:I

    or-int/2addr v1, v2

    const v2, 0x9000

    if-eq v1, v2, :cond_3c

    const/16 v2, 0x91

    if-eq v0, v2, :cond_3c

    .line 225
    iget-object p1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2$1;->this$1:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;

    iget-object v2, p1, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->this$0:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;

    iget-object p1, p1, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->val$command:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduCommand;

    iget v3, p1, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduCommand;->channel:I

    new-instance v5, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduException;

    invoke-direct {v5, v1}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduException;-><init>(I)V

    iget-object p0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2$1;->this$1:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;

    iget-object v6, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->val$resultCallback:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;

    iget-object v7, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->val$handler:Landroid/os/Handler;

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->-$$Nest$mcloseAndReturn(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;I[BLjava/lang/Throwable;Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;Landroid/os/Handler;)V

    return-void

    .line 230
    :cond_3c
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2$1;->this$1:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;

    iget v1, v0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->val$index:I

    iget-object v0, v0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->val$commands:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ge v1, v0, :cond_66

    iget-object v0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2$1;->this$1:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;

    iget-object v0, v0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->val$resultCallback:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;

    .line 232
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;->shouldContinueOnIntermediateResult(Lcom/android/internal/telephony/uicc/IccIoResult;)Z

    move-result v0

    if-eqz v0, :cond_66

    .line 236
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2$1;->this$1:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;

    iget-object p1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->this$0:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;

    iget-object v0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->val$commands:Ljava/util/List;

    iget v1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->val$index:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->val$resultCallback:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;

    iget-object p0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->val$handler:Landroid/os/Handler;

    invoke-static {p1, v0, v1, v2, p0}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->-$$Nest$msendCommand(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;Ljava/util/List;ILcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;Landroid/os/Handler;)V

    goto :goto_78

    .line 239
    :cond_66
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2$1;->this$1:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;

    iget-object v0, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->this$0:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;

    iget-object v1, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->val$command:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduCommand;

    iget v1, v1, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduCommand;->channel:I

    iget-object v2, p1, Lcom/android/internal/telephony/uicc/IccIoResult;->payload:[B

    iget-object v4, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->val$resultCallback:Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;

    iget-object v5, p0, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2;->val$handler:Landroid/os/Handler;

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;->-$$Nest$mcloseAndReturn(Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender;I[BLjava/lang/Throwable;Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSenderResultCallback;Landroid/os/Handler;)V

    :goto_78
    return-void
.end method

.method public bridge synthetic blacklist onResult(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 219
    check-cast p1, Lcom/android/internal/telephony/uicc/IccIoResult;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/euicc/apdu/ApduSender$2$1;->onResult(Lcom/android/internal/telephony/uicc/IccIoResult;)V

    return-void
.end method
