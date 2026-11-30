.class Lcom/android/server/DropBoxManagerService$4;
.super Ljava/lang/Object;
.source "DropBoxManagerService.java"

# interfaces
.implements Lcom/ape/smartlab/manager/SmartLabEventManager$FlushListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/DropBoxManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/DropBoxManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/DropBoxManagerService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/DropBoxManagerService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 473
    iput-object p1, p0, Lcom/android/server/DropBoxManagerService$4;->this$0:Lcom/android/server/DropBoxManagerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFlush(Ljava/lang/String;Lcom/ape/smartlab/manager/BufferEntity;)V
    .registers 9
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "entity"    # Lcom/ape/smartlab/manager/BufferEntity;

    .line 476
    iget-object v0, p0, Lcom/android/server/DropBoxManagerService$4;->this$0:Lcom/android/server/DropBoxManagerService;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    iget-object v1, p2, Lcom/ape/smartlab/manager/BufferEntity;->buffer:[B

    const/4 v3, 0x0

    iget v4, p2, Lcom/ape/smartlab/manager/BufferEntity;->usedSize:I

    invoke-direct {v2, v1, v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    iget v1, p2, Lcom/ape/smartlab/manager/BufferEntity;->usedSize:I

    int-to-long v3, v1

    const/4 v5, 0x2

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/DropBoxManagerService;->addEntry(Ljava/lang/String;Ljava/io/InputStream;JI)V

    .line 477
    return-void
.end method
