.class Lsun/nio/ch/FileChannelImpl$Unmapper;
.super Ljava/lang/Object;
.source "FileChannelImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lsun/nio/ch/FileChannelImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Unmapper"
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field static volatile blacklist count:I

.field private static final blacklist nd:Lsun/nio/ch/NativeDispatcher;

.field static volatile blacklist totalCapacity:J

.field static volatile blacklist totalSize:J


# instance fields
.field private volatile blacklist address:J

.field private final blacklist cap:I

.field private final blacklist fd:Ljava/io/FileDescriptor;

.field private final blacklist size:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 848
    nop

    .line 852
    new-instance v0, Lsun/nio/ch/FileDispatcherImpl;

    invoke-direct {v0}, Lsun/nio/ch/FileDispatcherImpl;-><init>()V

    sput-object v0, Lsun/nio/ch/FileChannelImpl$Unmapper;->nd:Lsun/nio/ch/NativeDispatcher;

    return-void
.end method

.method private constructor blacklist <init>(JJILjava/io/FileDescriptor;)V
    .registers 12
    .param p1, "address"    # J
    .param p3, "size"    # J
    .param p5, "cap"    # I
    .param p6, "fd"    # Ljava/io/FileDescriptor;

    .line 866
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 867
    nop

    .line 868
    iput-wide p1, p0, Lsun/nio/ch/FileChannelImpl$Unmapper;->address:J

    .line 869
    iput-wide p3, p0, Lsun/nio/ch/FileChannelImpl$Unmapper;->size:J

    .line 870
    iput p5, p0, Lsun/nio/ch/FileChannelImpl$Unmapper;->cap:I

    .line 871
    iput-object p6, p0, Lsun/nio/ch/FileChannelImpl$Unmapper;->fd:Ljava/io/FileDescriptor;

    .line 873
    const-class v0, Lsun/nio/ch/FileChannelImpl$Unmapper;

    monitor-enter v0

    .line 874
    :try_start_f
    sget v1, Lsun/nio/ch/FileChannelImpl$Unmapper;->count:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lsun/nio/ch/FileChannelImpl$Unmapper;->count:I

    .line 875
    sget-wide v1, Lsun/nio/ch/FileChannelImpl$Unmapper;->totalSize:J

    add-long/2addr v1, p3

    sput-wide v1, Lsun/nio/ch/FileChannelImpl$Unmapper;->totalSize:J

    .line 876
    sget-wide v1, Lsun/nio/ch/FileChannelImpl$Unmapper;->totalCapacity:J

    int-to-long v3, p5

    add-long/2addr v1, v3

    sput-wide v1, Lsun/nio/ch/FileChannelImpl$Unmapper;->totalCapacity:J

    .line 877
    monitor-exit v0

    .line 878
    return-void

    .line 877
    :catchall_22
    move-exception v1

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_f .. :try_end_24} :catchall_22

    throw v1
.end method

.method synthetic constructor blacklist <init>(JJILjava/io/FileDescriptor;Lsun/nio/ch/FileChannelImpl-IA;)V
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p6}, Lsun/nio/ch/FileChannelImpl$Unmapper;-><init>(JJILjava/io/FileDescriptor;)V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 7

    .line 881
    iget-wide v0, p0, Lsun/nio/ch/FileChannelImpl$Unmapper;->address:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_9

    .line 882
    return-void

    .line 883
    :cond_9
    iget-wide v0, p0, Lsun/nio/ch/FileChannelImpl$Unmapper;->address:J

    iget-wide v4, p0, Lsun/nio/ch/FileChannelImpl$Unmapper;->size:J

    invoke-static {v0, v1, v4, v5}, Lsun/nio/ch/FileChannelImpl;->-$$Nest$smunmap0(JJ)I

    .line 884
    iput-wide v2, p0, Lsun/nio/ch/FileChannelImpl$Unmapper;->address:J

    .line 887
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl$Unmapper;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->valid()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 889
    :try_start_1a
    sget-object v0, Lsun/nio/ch/FileChannelImpl$Unmapper;->nd:Lsun/nio/ch/NativeDispatcher;

    iget-object v1, p0, Lsun/nio/ch/FileChannelImpl$Unmapper;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v0, v1}, Lsun/nio/ch/NativeDispatcher;->close(Ljava/io/FileDescriptor;)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_21} :catch_22

    .line 892
    goto :goto_23

    .line 890
    :catch_22
    move-exception v0

    .line 895
    :cond_23
    :goto_23
    const-class v0, Lsun/nio/ch/FileChannelImpl$Unmapper;

    monitor-enter v0

    .line 896
    :try_start_26
    sget v1, Lsun/nio/ch/FileChannelImpl$Unmapper;->count:I

    add-int/lit8 v1, v1, -0x1

    sput v1, Lsun/nio/ch/FileChannelImpl$Unmapper;->count:I

    .line 897
    sget-wide v1, Lsun/nio/ch/FileChannelImpl$Unmapper;->totalSize:J

    iget-wide v3, p0, Lsun/nio/ch/FileChannelImpl$Unmapper;->size:J

    sub-long/2addr v1, v3

    sput-wide v1, Lsun/nio/ch/FileChannelImpl$Unmapper;->totalSize:J

    .line 898
    sget-wide v1, Lsun/nio/ch/FileChannelImpl$Unmapper;->totalCapacity:J

    iget v3, p0, Lsun/nio/ch/FileChannelImpl$Unmapper;->cap:I

    int-to-long v3, v3

    sub-long/2addr v1, v3

    sput-wide v1, Lsun/nio/ch/FileChannelImpl$Unmapper;->totalCapacity:J

    .line 899
    monitor-exit v0

    .line 900
    return-void

    .line 899
    :catchall_3d
    move-exception v1

    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_26 .. :try_end_3f} :catchall_3d

    throw v1
.end method
