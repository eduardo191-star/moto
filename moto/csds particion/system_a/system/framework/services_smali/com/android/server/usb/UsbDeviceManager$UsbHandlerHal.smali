.class final Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;
.super Lcom/android/server/usb/UsbDeviceManager$UsbHandler;
.source "UsbDeviceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/usb/UsbDeviceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "UsbHandlerHal"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal$ServiceNotification;,
        Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal$UsbGadgetDeathRecipient;
    }
.end annotation


# static fields
.field private static final ENUMERATION_TIME_OUT_MS:I = 0x7d0

.field protected static final GADGET_HAL_FQ_NAME:Ljava/lang/String; = "android.hardware.usb.gadget@1.0::IUsbGadget"

.field private static final SET_FUNCTIONS_LEEWAY_MS:I = 0x1f4

.field private static final SET_FUNCTIONS_TIMEOUT_MS:I = 0xbb8

.field private static final USB_GADGET_HAL_DEATH_COOKIE:I = 0x7d0


# instance fields
.field private mCurrentRequest:I

.field protected mCurrentUsbFunctionsRequested:Z

.field private final mGadgetProxyLock:Ljava/lang/Object;


# direct methods
.method static bridge synthetic -$$Nest$fgetmGadgetProxyLock(Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->mGadgetProxyLock:Ljava/lang/Object;

    return-object p0
.end method

.method constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/usb/UsbDeviceManager;Lcom/android/server/usb/UsbAlsaManager;Lcom/android/server/usb/UsbPermissionManager;)V
    .registers 11
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "deviceManager"    # Lcom/android/server/usb/UsbDeviceManager;
    .param p4, "alsaManager"    # Lcom/android/server/usb/UsbAlsaManager;
    .param p5, "permissionManager"    # Lcom/android/server/usb/UsbPermissionManager;

    .line 2424
    invoke-direct/range {p0 .. p5}, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/usb/UsbDeviceManager;Lcom/android/server/usb/UsbAlsaManager;Lcom/android/server/usb/UsbPermissionManager;)V

    .line 2380
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->mGadgetProxyLock:Ljava/lang/Object;

    .line 2390
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->mCurrentRequest:I

    .line 2425
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetsUsbOperationCount()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    .line 2428
    .local v1, "operationId":I
    :try_start_15
    iget-object v2, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->mGadgetProxyLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_18
    .catch Ljava/util/NoSuchElementException; {:try_start_15 .. :try_end_18} :catch_40
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_18} :catch_3e

    .line 2429
    const-wide/16 v3, 0x0

    :try_start_1a
    iput-wide v3, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentFunctions:J

    .line 2430
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->mCurrentUsbFunctionsRequested:Z

    .line 2431
    const/4 v3, -0x1

    iput v3, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mUsbSpeed:I

    .line 2432
    const/16 v3, 0xa

    iput v3, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentGadgetHalVersion:I

    .line 2433
    invoke-virtual {p0}, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->updateUsbGadgetHalVersion()V

    .line 2434
    monitor-exit v2
    :try_end_2a
    .catchall {:try_start_1a .. :try_end_2a} :catchall_42

    .line 2435
    :try_start_2a
    new-instance v2, Ljava/io/File;

    const-string v3, "/sys/class/android_usb/android0/state"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-static {v2, v0, v3}, Landroid/os/FileUtils;->readTextFile(Ljava/io/File;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 2436
    .local v0, "state":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->updateState(Ljava/lang/String;)V
    :try_end_3d
    .catch Ljava/util/NoSuchElementException; {:try_start_2a .. :try_end_3d} :catch_40
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_3d} :catch_3e

    .line 2441
    .end local v0    # "state":Ljava/lang/String;
    :goto_3d
    goto :goto_5b

    .line 2439
    :catch_3e
    move-exception v0

    goto :goto_45

    .line 2437
    :catch_40
    move-exception v0

    goto :goto_50

    .line 2434
    :catchall_42
    move-exception v0

    :try_start_43
    monitor-exit v2
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_42

    .end local v1    # "operationId":I
    .end local p0    # "this":Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;
    .end local p1    # "looper":Landroid/os/Looper;
    .end local p2    # "context":Landroid/content/Context;
    .end local p3    # "deviceManager":Lcom/android/server/usb/UsbDeviceManager;
    .end local p4    # "alsaManager":Lcom/android/server/usb/UsbAlsaManager;
    .end local p5    # "permissionManager":Lcom/android/server/usb/UsbPermissionManager;
    :try_start_44
    throw v0
    :try_end_45
    .catch Ljava/util/NoSuchElementException; {:try_start_44 .. :try_end_45} :catch_40
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_45} :catch_3e

    .line 2439
    .restart local v1    # "operationId":I
    .restart local p0    # "this":Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;
    .restart local p1    # "looper":Landroid/os/Looper;
    .restart local p2    # "context":Landroid/content/Context;
    .restart local p3    # "deviceManager":Lcom/android/server/usb/UsbDeviceManager;
    .restart local p4    # "alsaManager":Lcom/android/server/usb/UsbAlsaManager;
    .restart local p5    # "permissionManager":Lcom/android/server/usb/UsbPermissionManager;
    :goto_45
    nop

    .line 2440
    .local v0, "e":Ljava/lang/Exception;
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Error initializing UsbHandler"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_5b

    .line 2437
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_50
    nop

    .line 2438
    .local v0, "e":Ljava/util/NoSuchElementException;
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Usb gadget hal not found"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v0    # "e":Ljava/util/NoSuchElementException;
    goto :goto_3d

    .line 2442
    :goto_5b
    return-void
.end method

.method private setUsbConfig(JZI)V
    .registers 21
    .param p1, "config"    # J
    .param p3, "chargingFunctions"    # Z
    .param p4, "operationId"    # I

    .line 2615
    move-object/from16 v1, p0

    move-wide/from16 v10, p1

    move/from16 v12, p3

    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setUsbConfig("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ") request:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v1, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->mCurrentRequest:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v1, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->mCurrentRequest:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2619
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 2620
    const/16 v13, 0xf

    invoke-virtual {v1, v13}, Landroid/os/Handler;->removeMessages(I)V

    .line 2621
    const/16 v2, 0xe

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 2623
    iget-object v14, v1, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->mGadgetProxyLock:Ljava/lang/Object;

    monitor-enter v14

    .line 2624
    :try_start_3f
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetmUsbGadgetHal()Lcom/android/server/usb/hal/gadget/UsbGadgetHal;

    move-result-object v2

    if-nez v2, :cond_55

    .line 2625
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "setUsbConfig mUsbGadgetHal is null"

    invoke-static {v0, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2626
    monitor-exit v14
    :try_end_50
    .catchall {:try_start_3f .. :try_end_50} :catchall_51

    return-void

    .line 2656
    :catchall_51
    move-exception v0

    move/from16 v15, p4

    goto :goto_ac

    .line 2629
    :cond_55
    const-wide/16 v2, 0x1

    and-long/2addr v2, v10

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const/4 v3, 0x0

    if-eqz v2, :cond_6f

    .line 2633
    :try_start_5f
    const-class v2, Landroid/debug/AdbManagerInternal;

    invoke-static {v2}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/debug/AdbManagerInternal;

    .line 2634
    invoke-virtual {v2, v3}, Landroid/debug/AdbManagerInternal;->startAdbdForTransport(B)V

    goto :goto_7a

    .line 2653
    :catch_6b
    move-exception v0

    move/from16 v15, p4

    goto :goto_a0

    .line 2639
    :cond_6f
    const-class v2, Landroid/debug/AdbManagerInternal;

    invoke-static {v2}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/debug/AdbManagerInternal;

    .line 2640
    invoke-virtual {v2, v3}, Landroid/debug/AdbManagerInternal;->stopAdbdForTransport(B)V

    .line 2642
    :goto_7a
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetmUsbGadgetHal()Lcom/android/server/usb/hal/gadget/UsbGadgetHal;

    move-result-object v2

    iget v3, v1, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->mCurrentRequest:I
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_5f .. :try_end_80} :catch_6b
    .catchall {:try_start_5f .. :try_end_80} :catchall_51

    const/16 v7, 0x9c4

    move/from16 v15, p4

    int-to-long v8, v15

    move-wide/from16 v4, p1

    move/from16 v6, p3

    :try_start_89
    invoke-interface/range {v2 .. v9}, Lcom/android/server/usb/hal/gadget/UsbGadgetHal;->setCurrentUsbFunctions(IJZIJ)V

    .line 2645
    const-wide/16 v2, 0xbb8

    invoke-virtual {v1, v13, v12, v2, v3}, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->sendMessageDelayed(IZJ)V

    .line 2647
    iget-boolean v2, v1, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mConnected:Z

    if-eqz v2, :cond_9f

    .line 2649
    const-wide/16 v2, 0x1388

    invoke-virtual {v1, v0, v12, v2, v3}, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->sendMessageDelayed(IZJ)V
    :try_end_9a
    .catch Ljava/lang/Exception; {:try_start_89 .. :try_end_9a} :catch_9d
    .catchall {:try_start_89 .. :try_end_9a} :catchall_9b

    goto :goto_9f

    .line 2656
    :catchall_9b
    move-exception v0

    goto :goto_ac

    .line 2653
    :catch_9d
    move-exception v0

    goto :goto_a0

    .line 2655
    :cond_9f
    :goto_9f
    goto :goto_aa

    .line 2653
    :goto_a0
    nop

    .line 2654
    .local v0, "e":Ljava/lang/Exception;
    :try_start_a1
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Remoteexception while calling setCurrentUsbFunctions"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2656
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_aa
    monitor-exit v14

    .line 2657
    return-void

    .line 2656
    :goto_ac
    monitor-exit v14
    :try_end_ad
    .catchall {:try_start_a1 .. :try_end_ad} :catchall_9b

    throw v0
.end method


# virtual methods
.method public getUsbSpeedCb(I)V
    .registers 2
    .param p1, "speed"    # I

    .line 2605
    iput p1, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mUsbSpeed:I

    .line 2606
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .registers 9
    .param p1, "msg"    # Landroid/os/Message;

    .line 2472
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_1ae

    .line 2580
    :pswitch_7
    invoke-super {p0, p1}, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_1ac

    .line 2567
    :pswitch_c
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetmUsbGadgetHal()Lcom/android/server/usb/hal/gadget/UsbGadgetHal;

    move-result-object v0

    if-nez v0, :cond_1e

    .line 2568
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "mUsbGadgetHal is null"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2569
    goto/16 :goto_1ac

    .line 2573
    :cond_1e
    :try_start_1e
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetmUsbGadgetHal()Lcom/android/server/usb/hal/gadget/UsbGadgetHal;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/usb/hal/gadget/UsbGadgetHal;->getGadgetHalVersion()I

    move-result v0

    iput v0, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentGadgetHalVersion:I
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_28} :catch_2a

    .line 2576
    goto/16 :goto_1ac

    .line 2574
    :catch_2a
    move-exception v0

    .line 2575
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "update Usb gadget version failed"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2578
    .end local v0    # "e":Landroid/os/RemoteException;
    goto/16 :goto_1ac

    .line 2554
    :pswitch_37
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetsUsbOperationCount()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 2555
    .local v0, "operationId":I
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetmUsbGadgetHal()Lcom/android/server/usb/hal/gadget/UsbGadgetHal;

    move-result-object v1

    if-nez v1, :cond_60

    .line 2556
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "mGadgetHal is null, operationId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2557
    goto/16 :goto_1ac

    .line 2561
    :cond_60
    :try_start_60
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetmUsbGadgetHal()Lcom/android/server/usb/hal/gadget/UsbGadgetHal;

    move-result-object v1

    int-to-long v2, v0

    invoke-interface {v1, v2, v3}, Lcom/android/server/usb/hal/gadget/UsbGadgetHal;->getUsbSpeed(J)V
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_68} :catch_6a

    .line 2564
    goto/16 :goto_1ac

    .line 2562
    :catch_6a
    move-exception v1

    .line 2563
    .local v1, "e":Ljava/lang/Exception;
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    const-string v3, "get UsbSpeed failed"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2565
    .end local v1    # "e":Ljava/lang/Exception;
    goto/16 :goto_1ac

    .line 2532
    .end local v0    # "operationId":I
    :pswitch_76
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetsUsbOperationCount()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 2533
    .restart local v0    # "operationId":I
    iget-object v3, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->mGadgetProxyLock:Ljava/lang/Object;

    monitor-enter v3

    .line 2534
    :try_start_81
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetmUsbGadgetHal()Lcom/android/server/usb/hal/gadget/UsbGadgetHal;

    move-result-object v4

    if-nez v4, :cond_96

    .line 2535
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "reset Usb Gadget mUsbGadgetHal is null"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2536
    monitor-exit v3
    :try_end_92
    .catchall {:try_start_81 .. :try_end_92} :catchall_94

    goto/16 :goto_1ac

    .line 2551
    :catchall_94
    move-exception v1

    goto :goto_bd

    .line 2542
    :cond_96
    const/16 v4, 0x8

    :try_start_98
    invoke-virtual {p0, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 2543
    iget-boolean v4, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mConfigured:Z

    if-eqz v4, :cond_a4

    .line 2544
    iput-boolean v2, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mResetUsbGadgetDisableDebounce:Z

    goto :goto_a4

    .line 2547
    :catch_a2
    move-exception v2

    goto :goto_ad

    .line 2546
    :cond_a4
    :goto_a4
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetmUsbGadgetHal()Lcom/android/server/usb/hal/gadget/UsbGadgetHal;

    move-result-object v2

    int-to-long v4, v0

    invoke-interface {v2, v4, v5}, Lcom/android/server/usb/hal/gadget/UsbGadgetHal;->reset(J)V
    :try_end_ac
    .catch Ljava/lang/Exception; {:try_start_98 .. :try_end_ac} :catch_a2
    .catchall {:try_start_98 .. :try_end_ac} :catchall_94

    .line 2550
    goto :goto_ba

    .line 2547
    :goto_ad
    nop

    .line 2548
    .local v2, "e":Ljava/lang/Exception;
    :try_start_ae
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "reset Usb Gadget failed"

    invoke-static {v4, v5, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2549
    iput-boolean v1, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mResetUsbGadgetDisableDebounce:Z

    .line 2551
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_ba
    monitor-exit v3

    .line 2552
    goto/16 :goto_1ac

    .line 2551
    :goto_bd
    monitor-exit v3
    :try_end_be
    .catchall {:try_start_ae .. :try_end_be} :catchall_94

    throw v1

    .line 2517
    .end local v0    # "operationId":I
    :pswitch_bf
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v2, :cond_c4

    goto :goto_c5

    :cond_c4
    move v2, v1

    :goto_c5
    move v0, v2

    .line 2518
    .local v0, "preexisting":Z
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetsUsbOperationCount()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v3

    .line 2519
    .local v3, "operationId":I
    iget-object v4, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->mGadgetProxyLock:Ljava/lang/Object;

    monitor-enter v4

    .line 2521
    :try_start_d1
    iget-object v2, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mUsbDeviceManager:Lcom/android/server/usb/UsbDeviceManager;

    const/4 v5, 0x0

    invoke-static {v2, v5}, Lcom/android/server/usb/hal/gadget/UsbGadgetHalInstance;->getInstance(Lcom/android/server/usb/UsbDeviceManager;Lcom/android/internal/util/IndentingPrintWriter;)Lcom/android/server/usb/hal/gadget/UsbGadgetHal;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfputmUsbGadgetHal(Lcom/android/server/usb/hal/gadget/UsbGadgetHal;)V

    .line 2523
    iget-boolean v2, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentFunctionsApplied:Z

    if-nez v2, :cond_eb

    if-nez v0, :cond_eb

    .line 2524
    iget-wide v5, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentFunctions:J

    invoke-virtual {p0, v5, v6, v1, v3}, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->setEnabledFunctions(JZI)V
    :try_end_e6
    .catch Ljava/util/NoSuchElementException; {:try_start_d1 .. :try_end_e6} :catch_e9
    .catchall {:try_start_d1 .. :try_end_e6} :catchall_e7

    goto :goto_eb

    .line 2529
    :catchall_e7
    move-exception v1

    goto :goto_f9

    .line 2526
    :catch_e9
    move-exception v1

    goto :goto_ec

    .line 2528
    :cond_eb
    :goto_eb
    goto :goto_f6

    .line 2526
    :goto_ec
    nop

    .line 2527
    .local v1, "e":Ljava/util/NoSuchElementException;
    :try_start_ed
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    const-string v5, "Usb gadget hal not found"

    invoke-static {v2, v5, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2529
    .end local v1    # "e":Ljava/util/NoSuchElementException;
    :goto_f6
    monitor-exit v4

    .line 2530
    goto/16 :goto_1ac

    .line 2529
    :goto_f9
    monitor-exit v4
    :try_end_fa
    .catchall {:try_start_ed .. :try_end_fa} :catchall_e7

    throw v1

    .line 2505
    .end local v0    # "preexisting":Z
    .end local v3    # "operationId":I
    :pswitch_fb
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetsUsbOperationCount()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 2506
    .local v0, "operationId":I
    iget v3, p1, Landroid/os/Message;->arg1:I

    if-eq v3, v2, :cond_1ac

    .line 2507
    iget-wide v2, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentFunctions:J

    const-wide/16 v4, 0x2

    cmp-long v2, v2, v4

    if-nez v2, :cond_114

    .line 2508
    invoke-virtual {p0, v0}, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->notifyAccessoryModeExit(I)V

    goto/16 :goto_1ac

    .line 2512
    :cond_114
    iget-wide v2, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mScreenUnlockedFunctions:J

    invoke-virtual {p0, v2, v3, v1, v0}, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->setEnabledFunctions(JZI)V

    goto/16 :goto_1ac

    .line 2487
    .end local v0    # "operationId":I
    :pswitch_11b
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "processing MSG_GET_CURRENT_USB_FUNCTIONS"

    invoke-static {v0, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2488
    iput-boolean v2, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentUsbFunctionsReceived:Z

    .line 2489
    iget v0, p1, Landroid/os/Message;->arg2:I

    .line 2491
    .restart local v0    # "operationId":I
    iget-boolean v3, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->mCurrentUsbFunctionsRequested:Z

    if-eqz v3, :cond_170

    .line 2492
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "updating mCurrentFunctions"

    invoke-static {v3, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2494
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const-wide/16 v5, -0x2

    and-long/2addr v3, v5

    iput-wide v3, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentFunctions:J

    .line 2495
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "mCurrentFunctions:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentFunctions:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "applied:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2497
    iget v3, p1, Landroid/os/Message;->arg1:I

    if-ne v3, v2, :cond_16e

    move v1, v2

    :cond_16e
    iput-boolean v1, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentFunctionsApplied:Z

    .line 2499
    :cond_170
    invoke-virtual {p0, v0}, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->finishBoot(I)V

    .line 2500
    goto :goto_1ac

    .line 2478
    .end local v0    # "operationId":I
    :pswitch_174
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetsUsbOperationCount()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 2479
    .restart local v0    # "operationId":I
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Set functions timed out! no reply from usb hal ,operationId:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2481
    iget v3, p1, Landroid/os/Message;->arg1:I

    if-eq v3, v2, :cond_1ac

    .line 2483
    iget-wide v2, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mScreenUnlockedFunctions:J

    invoke-virtual {p0, v2, v3, v1, v0}, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->setEnabledFunctions(JZI)V

    goto :goto_1ac

    .line 2474
    .end local v0    # "operationId":I
    :pswitch_19e
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetsUsbOperationCount()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 2475
    .restart local v0    # "operationId":I
    const-wide/16 v2, 0x0

    invoke-virtual {p0, v2, v3, v1, v0}, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->setEnabledFunctions(JZI)V

    .line 2476
    nop

    .line 2582
    .end local v0    # "operationId":I
    :cond_1ac
    :goto_1ac
    return-void

    nop

    :pswitch_data_1ae
    .packed-switch 0xe
        :pswitch_19e
        :pswitch_174
        :pswitch_11b
        :pswitch_fb
        :pswitch_bf
        :pswitch_76
        :pswitch_7
        :pswitch_7
        :pswitch_37
        :pswitch_c
    .end packed-switch
.end method

.method public handlerInitDone(I)V
    .registers 5
    .param p1, "operationId"    # I

    .line 2720
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetmUsbGadgetHal()Lcom/android/server/usb/hal/gadget/UsbGadgetHal;

    move-result-object v0

    int-to-long v1, p1

    invoke-interface {v0, v1, v2}, Lcom/android/server/usb/hal/gadget/UsbGadgetHal;->getCurrentUsbFunctions(J)V

    .line 2721
    return-void
.end method

.method public resetCb(I)V
    .registers 4
    .param p1, "status"    # I

    .line 2610
    if-eqz p1, :cond_c

    .line 2611
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "resetCb fail"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2612
    :cond_c
    return-void
.end method

.method public setCurrentUsbFunctionsCb(JIIJZ)V
    .registers 11
    .param p1, "functions"    # J
    .param p3, "status"    # I
    .param p4, "mRequest"    # I
    .param p5, "mFunctions"    # J
    .param p7, "mChargingFunctions"    # Z

    .line 2588
    iget v0, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->mCurrentRequest:I

    if-ne v0, p4, :cond_10

    const/16 v0, 0xf

    invoke-virtual {p0, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_10

    cmp-long v1, p5, p1

    if-eqz v1, :cond_11

    :cond_10
    goto :goto_4c

    .line 2593
    :cond_11
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 2594
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "notifyCurrentFunction request:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " status:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2595
    if-nez p3, :cond_3b

    .line 2596
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentFunctionsApplied:Z

    goto :goto_4b

    .line 2597
    :cond_3b
    if-nez p7, :cond_4b

    .line 2598
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Setting default fuctions"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2599
    const/16 v0, 0xe

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 2601
    :cond_4b
    :goto_4b
    return-void

    .line 2590
    :goto_4c
    return-void
.end method

.method protected setEnabledFunctions(JZI)V
    .registers 16
    .param p1, "functions"    # J
    .param p3, "forceRestart"    # Z
    .param p4, "operationId"    # I

    .line 2667
    iget v0, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentGadgetHalVersion:I

    const/16 v1, 0xc

    const-wide/16 v2, 0x0

    if-ge v0, v1, :cond_19

    .line 2668
    const-wide/16 v0, 0x400

    and-long/2addr v0, p1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_19

    .line 2669
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Could not set unsupported function for the GadgetHal"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2670
    return-void

    .line 2674
    :cond_19
    iget-wide v0, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentFunctions:J

    const-wide/16 v4, 0x1000

    and-long/2addr v0, v4

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    const/4 v6, 0x0

    if-eqz v0, :cond_26

    move v0, v1

    goto :goto_27

    :cond_26
    move v0, v6

    .line 2675
    .local v0, "isInSecureVaultMode":Z
    :goto_27
    and-long v7, p1, v4

    cmp-long v7, v7, v2

    if-eqz v7, :cond_2f

    move v7, v1

    goto :goto_30

    :cond_2f
    move v7, v6

    .line 2676
    .local v7, "willBeInSecureVaultMode":Z
    :goto_30
    if-eqz v0, :cond_34

    if-eqz v7, :cond_38

    :cond_34
    if-nez v0, :cond_42

    if-eqz v7, :cond_42

    .line 2678
    :cond_38
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v8

    const-string v9, "forcing restart due to be entering/exiting secure vault mode"

    invoke-static {v8, v9}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2679
    const/4 p3, 0x1

    .line 2682
    :cond_42
    iget-wide v8, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentFunctions:J

    cmp-long v8, v8, p1

    if-nez v8, :cond_4e

    iget-boolean v8, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentFunctionsApplied:Z

    if-eqz v8, :cond_4e

    if-eqz p3, :cond_a1

    .line 2685
    :cond_4e
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Setting USB config to "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1, p2}, Landroid/hardware/usb/UsbManager;->usbFunctionsToString(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2686
    iput-wide p1, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentFunctions:J

    .line 2687
    iput-boolean v6, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mCurrentFunctionsApplied:Z

    .line 2689
    iput-boolean v6, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->mCurrentUsbFunctionsRequested:Z

    .line 2691
    if-eqz v7, :cond_81

    .line 2692
    invoke-static {}, Lcom/android/server/usb/UsbDeviceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v8

    const-string v9, "Entering secure vault mode as mtp mode"

    invoke-static {v8, v9}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2693
    const-wide/16 v8, -0x1001

    and-long/2addr p1, v8

    .line 2694
    const-wide/16 v8, 0x4

    or-long/2addr p1, v8

    .line 2698
    :cond_81
    cmp-long v2, p1, v2

    if-nez v2, :cond_86

    goto :goto_87

    :cond_86
    move v1, v6

    .line 2699
    .local v1, "chargingFunctions":Z
    :goto_87
    invoke-virtual {p0, p1, p2}, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->getAppliedFunctions(J)J

    move-result-wide p1

    .line 2702
    invoke-direct {p0, p1, p2, v1, p4}, Lcom/android/server/usb/UsbDeviceManager$UsbHandlerHal;->setUsbConfig(JZI)V

    .line 2705
    if-eqz v7, :cond_94

    .line 2706
    const-wide/16 v2, -0x5

    and-long/2addr p1, v2

    .line 2707
    or-long/2addr p1, v4

    .line 2711
    :cond_94
    iget-boolean v2, p0, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->mBootCompleted:Z

    if-eqz v2, :cond_a1

    invoke-virtual {p0, p1, p2}, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->isUsbDataTransferActive(J)Z

    move-result v2

    if-eqz v2, :cond_a1

    .line 2713
    invoke-virtual {p0, p1, p2}, Lcom/android/server/usb/UsbDeviceManager$UsbHandler;->updateUsbStateBroadcastIfNeeded(J)V

    .line 2716
    .end local v1    # "chargingFunctions":Z
    :cond_a1
    return-void
.end method
