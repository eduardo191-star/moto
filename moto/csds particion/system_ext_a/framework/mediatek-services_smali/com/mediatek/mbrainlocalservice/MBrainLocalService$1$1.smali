.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;
.super Ljava/lang/Object;
.source "MBrainLocalService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;->notifyAMSChange(ZILjava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;

.field final synthetic val$isOnTop:Z

.field final synthetic val$packageName:Ljava/lang/String;

.field final synthetic val$pid:I

.field final synthetic val$uid:I


# direct methods
.method constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;ZILjava/lang/String;I)V
    .registers 6
    .param p1, "this$1"    # Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 188
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->this$1:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;

    iput-boolean p2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->val$isOnTop:Z

    iput p3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->val$uid:I

    iput-object p4, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->val$packageName:Ljava/lang/String;

    iput p5, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->val$pid:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 191
    iget-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->val$isOnTop:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->this$1:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;

    iget v0, v0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;->lastTopUid:I

    iget v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->val$uid:I

    if-eq v0, v1, :cond_18

    :cond_c
    iget-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->val$isOnTop:Z

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->this$1:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;

    iget v0, v0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;->lastBackgroundUid:I

    iget v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->val$uid:I

    if-ne v0, v1, :cond_19

    .line 193
    :cond_18
    return-void

    .line 195
    :cond_19
    iget-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->val$isOnTop:Z

    if-eqz v0, :cond_24

    .line 196
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->this$1:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;

    iget v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->val$uid:I

    iput v1, v0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;->lastTopUid:I

    goto :goto_2a

    .line 198
    :cond_24
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->this$1:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;

    iget v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->val$uid:I

    iput v1, v0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;->lastBackgroundUid:I

    .line 201
    :goto_2a
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->this$1:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;

    iget-object v0, v0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    iget-boolean v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->val$isOnTop:Z

    iget v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->val$uid:I

    iget-object v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->val$packageName:Ljava/lang/String;

    iget v4, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;->val$pid:I

    invoke-static {v0, v1, v2, v3, v4}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mnotifyAppSwitch(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;ZILjava/lang/String;I)Z

    .line 202
    return-void
.end method
