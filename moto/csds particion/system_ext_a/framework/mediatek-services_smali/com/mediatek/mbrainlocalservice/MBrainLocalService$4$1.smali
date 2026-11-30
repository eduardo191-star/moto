.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4$1;
.super Ljava/lang/Object;
.source "MBrainLocalService.java"

# interfaces
.implements Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceManagerStub;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;


# direct methods
.method constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;)V
    .registers 2
    .param p1, "this$1"    # Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 498
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4$1;->this$1:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
