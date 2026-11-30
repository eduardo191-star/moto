.class public Lcom/android/server/ranging/oob/OobController;
.super Ljava/lang/Object;
.source "OobController.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "OobController"


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mConnections:Ljava/util/concurrent/ConcurrentMap;

.field private final mInjector:Lcom/android/server/ranging/RangingInjector;

.field private mOobDataSender:Landroid/ranging/oob/IOobSendDataListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAlarmManager(Lcom/android/server/ranging/oob/OobController;)Landroid/app/AlarmManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController;->mAlarmManager:Landroid/app/AlarmManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnections(Lcom/android/server/ranging/oob/OobController;)Ljava/util/concurrent/ConcurrentMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController;->mConnections:Ljava/util/concurrent/ConcurrentMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInjector(Lcom/android/server/ranging/oob/OobController;)Lcom/android/server/ranging/RangingInjector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController;->mInjector:Lcom/android/server/ranging/RangingInjector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOobDataSender(Lcom/android/server/ranging/oob/OobController;)Landroid/ranging/oob/IOobSendDataListener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController;->mOobDataSender:Landroid/ranging/oob/IOobSendDataListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/ranging/oob/OobController;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/server/ranging/RangingInjector;)V
    .registers 3

    .line 234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 53
    iput-object v0, p0, Lcom/android/server/ranging/oob/OobController;->mOobDataSender:Landroid/ranging/oob/IOobSendDataListener;

    .line 235
    iput-object p1, p0, Lcom/android/server/ranging/oob/OobController;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 236
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/ranging/oob/OobController;->mConnections:Ljava/util/concurrent/ConcurrentMap;

    .line 237
    invoke-virtual {p1}, Lcom/android/server/ranging/RangingInjector;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class v0, Landroid/app/AlarmManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AlarmManager;

    iput-object p1, p0, Lcom/android/server/ranging/oob/OobController;->mAlarmManager:Landroid/app/AlarmManager;

    return-void
.end method


# virtual methods
.method public createConnection(Landroid/ranging/oob/OobHandle;)Lcom/android/server/ranging/oob/OobController$OobConnection;
    .registers 3

    .line 248
    new-instance v0, Lcom/android/server/ranging/oob/OobController$OobConnection;

    invoke-direct {v0, p0, p1}, Lcom/android/server/ranging/oob/OobController$OobConnection;-><init>(Lcom/android/server/ranging/oob/OobController;Landroid/ranging/oob/OobHandle;)V

    .line 249
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController;->mConnections:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0, p1, v0}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public handleOobClosed(Landroid/ranging/oob/OobHandle;)V
    .registers 4

    .line 283
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController;->mConnections:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/OobController$OobConnection;

    if-nez p0, :cond_23

    .line 285
    sget-object p0, Lcom/android/server/ranging/oob/OobController;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Attempted to close unknown oob connection "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ". Ignoring..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_23
    const/4 p1, 0x1

    .line 287
    invoke-static {p0, p1}, Lcom/android/server/ranging/oob/OobController$OobConnection;->-$$Nest$mclose(Lcom/android/server/ranging/oob/OobController$OobConnection;I)V

    return-void
.end method

.method public handleOobDataReceived(Landroid/ranging/oob/OobHandle;[B)V
    .registers 4

    .line 254
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController;->mConnections:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/OobController$OobConnection;

    if-nez p0, :cond_23

    .line 256
    sget-object p0, Lcom/android/server/ranging/oob/OobController;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Received message on unknown connection "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ". Ignoring..."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 258
    :cond_23
    invoke-static {p0, p2}, Lcom/android/server/ranging/oob/OobController$OobConnection;->-$$Nest$mhandleReceiveData(Lcom/android/server/ranging/oob/OobController$OobConnection;[B)V

    return-void
.end method

.method public handleOobDeviceDisconnected(Landroid/ranging/oob/OobHandle;)V
    .registers 5

    .line 263
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController;->mConnections:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/OobController$OobConnection;

    if-nez p0, :cond_23

    .line 265
    sget-object p0, Lcom/android/server/ranging/oob/OobController;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown peer disconnected on handle "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ". Ignoring..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 267
    :cond_23
    sget-object v0, Lcom/android/server/ranging/oob/OobController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "A peer with an active connection has disconnected on handle "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    invoke-static {p0}, Lcom/android/server/ranging/oob/OobController$OobConnection;->-$$Nest$mhandleDisconnect(Lcom/android/server/ranging/oob/OobController$OobConnection;)V

    return-void
.end method

.method public handleOobDeviceReconnected(Landroid/ranging/oob/OobHandle;)V
    .registers 5

    .line 273
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController;->mConnections:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/OobController$OobConnection;

    if-nez p0, :cond_23

    .line 275
    sget-object p0, Lcom/android/server/ranging/oob/OobController;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown peer reconnected on handle "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ". Ignoring..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 277
    :cond_23
    sget-object v0, Lcom/android/server/ranging/oob/OobController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The peer on handle "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " has reconnected"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    invoke-static {p0}, Lcom/android/server/ranging/oob/OobController$OobConnection;->-$$Nest$mhandleReconnect(Lcom/android/server/ranging/oob/OobController$OobConnection;)V

    return-void
.end method

.method public registerDataSender(Landroid/ranging/oob/IOobSendDataListener;)V
    .registers 4

    .line 241
    iget-object v0, p0, Lcom/android/server/ranging/oob/OobController;->mOobDataSender:Landroid/ranging/oob/IOobSendDataListener;

    if-eqz v0, :cond_b

    .line 242
    sget-object v0, Lcom/android/server/ranging/oob/OobController;->TAG:Ljava/lang/String;

    const-string v1, "Re-registered oob send data listener"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    :cond_b
    iput-object p1, p0, Lcom/android/server/ranging/oob/OobController;->mOobDataSender:Landroid/ranging/oob/IOobSendDataListener;

    return-void
.end method
