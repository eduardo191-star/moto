.class Lcom/android/server/sar/SarControl$CellInfoResultsCallback;
.super Landroid/telephony/TelephonyManager$CellInfoCallback;
.source "SarControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sar/SarControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CellInfoResultsCallback"
.end annotation


# instance fields
.field public cellInfo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/telephony/CellInfo;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/android/server/sar/SarControl;


# direct methods
.method private constructor <init>(Lcom/android/server/sar/SarControl;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 887
    iput-object p1, p0, Lcom/android/server/sar/SarControl$CellInfoResultsCallback;->this$0:Lcom/android/server/sar/SarControl;

    invoke-direct {p0}, Landroid/telephony/TelephonyManager$CellInfoCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized onCellInfo(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/CellInfo;",
            ">;)V"
        }
    .end annotation

    .local p1, "cellInfo":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/CellInfo;>;"
    monitor-enter p0

    .line 892
    :try_start_1
    iput-object p1, p0, Lcom/android/server/sar/SarControl$CellInfoResultsCallback;->cellInfo:Ljava/util/List;

    .line 893
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 894
    monitor-exit p0

    return-void

    .line 891
    .end local p0    # "this":Lcom/android/server/sar/SarControl$CellInfoResultsCallback;
    .end local p1    # "cellInfo":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/CellInfo;>;"
    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized wait(I)V
    .registers 4
    .param p1, "millis"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    monitor-enter p0

    .line 897
    :try_start_1
    iget-object v0, p0, Lcom/android/server/sar/SarControl$CellInfoResultsCallback;->cellInfo:Ljava/util/List;

    if-nez v0, :cond_c

    .line 898
    int-to-long v0, p1

    invoke-super {p0, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_a

    goto :goto_c

    .line 896
    .end local p0    # "this":Lcom/android/server/sar/SarControl$CellInfoResultsCallback;
    .end local p1    # "millis":I
    :catchall_a
    move-exception p1

    goto :goto_e

    .line 900
    .restart local p1    # "millis":I
    :cond_c
    :goto_c
    monitor-exit p0

    return-void

    .line 896
    .end local p1    # "millis":I
    :goto_e
    monitor-exit p0

    throw p1
.end method
