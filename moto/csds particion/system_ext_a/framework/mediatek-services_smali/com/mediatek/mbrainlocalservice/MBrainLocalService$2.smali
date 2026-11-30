.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$2;
.super Ljava/lang/Object;
.source "MBrainLocalService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->onBootPhase(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;


# direct methods
.method constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 226
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$2;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 229
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$2;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputisLaucherCheckerEnabled(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Z)V

    .line 230
    return-void
.end method
