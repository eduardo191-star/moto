.class Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;
.super Ljava/lang/Object;
.source "MtkSuppServHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkSuppServHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Task"
.end annotation


# instance fields
.field private blacklist mExtraBool:Z

.field private blacklist mExtraInt:I

.field private blacklist mExtraMsg:Ljava/lang/String;

.field private blacklist mTaskId:I

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkSuppServHelper;ILjava/lang/String;)V
    .registers 5
    .param p2, "taskId"    # I
    .param p3, "extraMsg"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 224
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 214
    const/4 p1, -0x1

    iput p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mTaskId:I

    .line 215
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mExtraBool:Z

    .line 216
    iput p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mExtraInt:I

    .line 217
    const-string p1, ""

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mExtraMsg:Ljava/lang/String;

    .line 225
    iput p2, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mTaskId:I

    .line 226
    iput-object p3, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mExtraMsg:Ljava/lang/String;

    .line 227
    return-void
.end method

.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkSuppServHelper;IZLjava/lang/String;)V
    .registers 6
    .param p2, "taskId"    # I
    .param p3, "b"    # Z
    .param p4, "extraMsg"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 219
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 214
    const/4 p1, -0x1

    iput p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mTaskId:I

    .line 215
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mExtraBool:Z

    .line 216
    iput p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mExtraInt:I

    .line 217
    const-string p1, ""

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mExtraMsg:Ljava/lang/String;

    .line 220
    iput p2, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mTaskId:I

    .line 221
    iput-boolean p3, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mExtraBool:Z

    .line 222
    iput-object p4, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mExtraMsg:Ljava/lang/String;

    .line 223
    return-void
.end method


# virtual methods
.method public blacklist getExtraBoolean()Z
    .registers 2

    .line 235
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mExtraBool:Z

    return v0
.end method

.method public blacklist getExtraInt()I
    .registers 2

    .line 232
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mExtraInt:I

    return v0
.end method

.method public blacklist getExtraMsg()Ljava/lang/String;
    .registers 2

    .line 238
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mExtraMsg:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getTaskId()I
    .registers 2

    .line 229
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mTaskId:I

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Task ID: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mTaskId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ExtraBool: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mExtraBool:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ExtraInt: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mExtraInt:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ExtraMsg: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->mExtraMsg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
