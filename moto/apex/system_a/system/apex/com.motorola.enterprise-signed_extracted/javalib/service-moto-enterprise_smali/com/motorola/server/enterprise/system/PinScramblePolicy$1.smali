.class Lcom/motorola/server/enterprise/system/PinScramblePolicy$1;
.super Landroid/database/ContentObserver;
.source "PinScramblePolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/system/PinScramblePolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/system/PinScramblePolicy;Landroid/os/Handler;)V
    .registers 3

    .line 56
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy$1;->this$0:Lcom/motorola/server/enterprise/system/PinScramblePolicy;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 5

    .line 59
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy$1;->this$0:Lcom/motorola/server/enterprise/system/PinScramblePolicy;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ContentObserver, onChange: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->-$$Nest$mslogd(Lcom/motorola/server/enterprise/system/PinScramblePolicy;Ljava/lang/String;)V

    .line 60
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PinScramblePolicy$1;->this$0:Lcom/motorola/server/enterprise/system/PinScramblePolicy;

    invoke-static {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->-$$Nest$mgetData(Lcom/motorola/server/enterprise/system/PinScramblePolicy;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iget p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPinScrambleState:I

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->-$$Nest$mupdatePinScrambleOnContentProvider(Lcom/motorola/server/enterprise/system/PinScramblePolicy;I)V

    return-void
.end method
