.class Lcom/mediatek/internal/telephony/MtkIncomingCallChecker$1;
.super Ljava/lang/Object;
.source "MtkIncomingCallChecker.java"

# interfaces
.implements Landroid/telecom/CallerInfoAsyncQuery$OnQueryCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/internal/telephony/MtkIncomingCallChecker;->startIncomingCallNumberCheck(Landroid/content/Context;ILjava/lang/String;Lcom/mediatek/internal/telephony/MtkIncomingCallChecker$OnCheckCompleteListener;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkIncomingCallChecker;

.field final synthetic blacklist val$number:Ljava/lang/String;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkIncomingCallChecker;Ljava/lang/String;)V
    .registers 3
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/MtkIncomingCallChecker;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 66
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkIncomingCallChecker$1;->this$0:Lcom/mediatek/internal/telephony/MtkIncomingCallChecker;

    iput-object p2, p0, Lcom/mediatek/internal/telephony/MtkIncomingCallChecker$1;->val$number:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onQueryComplete(ILjava/lang/Object;Landroid/telecom/CallerInfo;)V
    .registers 9
    .param p1, "token"    # I
    .param p2, "cookie"    # Ljava/lang/Object;
    .param p3, "info"    # Landroid/telecom/CallerInfo;

    .line 69
    if-nez p3, :cond_4

    const/4 v0, 0x0

    goto :goto_6

    :cond_4
    iget-boolean v0, p3, Landroid/telecom/CallerInfo;->contactExists:Z

    .line 70
    .local v0, "contactExists":Z
    :goto_6
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIncomingCallChecker$1;->this$0:Lcom/mediatek/internal/telephony/MtkIncomingCallChecker;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkIncomingCallChecker;->blockChecker:Lcom/mediatek/internal/telephony/MtkIncomingCallChecker$AsyncBlockCheckTask;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIncomingCallChecker$1;->val$number:Ljava/lang/String;

    .line 71
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkIncomingCallChecker$1;->val$number:Ljava/lang/String;

    if-eqz v3, :cond_1b

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkIncomingCallChecker$1;->val$number:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_19

    goto :goto_1b

    .line 73
    :cond_19
    const/4 v3, 0x1

    goto :goto_1c

    .line 72
    :cond_1b
    :goto_1b
    const/4 v3, 0x2

    .line 71
    :goto_1c
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 74
    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    .line 70
    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkIncomingCallChecker$AsyncBlockCheckTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 75
    return-void
.end method
