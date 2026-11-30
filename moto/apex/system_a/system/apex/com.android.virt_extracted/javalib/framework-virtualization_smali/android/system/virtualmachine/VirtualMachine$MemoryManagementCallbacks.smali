.class Landroid/system/virtualmachine/VirtualMachine$MemoryManagementCallbacks;
.super Ljava/lang/Object;
.source "VirtualMachine.java"

# interfaces
.implements Landroid/content/ComponentCallbacks2;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/system/virtualmachine/VirtualMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MemoryManagementCallbacks"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/system/virtualmachine/VirtualMachine;


# direct methods
.method private constructor blacklist <init>(Landroid/system/virtualmachine/VirtualMachine;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 262
    iput-object p1, p0, Landroid/system/virtualmachine/VirtualMachine$MemoryManagementCallbacks;->this$0:Landroid/system/virtualmachine/VirtualMachine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/system/virtualmachine/VirtualMachine;Landroid/system/virtualmachine/VirtualMachine$MemoryManagementCallbacks-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/system/virtualmachine/VirtualMachine$MemoryManagementCallbacks;-><init>(Landroid/system/virtualmachine/VirtualMachine;)V

    return-void
.end method


# virtual methods
.method public whitelist onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .line 264
    return-void
.end method

.method public whitelist onLowMemory()V
    .registers 1

    .line 267
    return-void
.end method

.method public whitelist onTrimMemory(I)V
    .registers 7
    .param p1, "level"    # I

    .line 273
    sparse-switch p1, :sswitch_data_34

    .line 291
    const/4 v0, 0x1

    .local v0, "vmTrimLevel":I
    goto :goto_d

    .line 287
    .end local v0    # "vmTrimLevel":I
    :sswitch_5
    const/4 v0, 0x0

    .line 288
    .restart local v0    # "vmTrimLevel":I
    goto :goto_d

    .line 275
    .end local v0    # "vmTrimLevel":I
    :sswitch_7
    const/4 v0, 0x0

    .line 276
    .restart local v0    # "vmTrimLevel":I
    goto :goto_d

    .line 278
    .end local v0    # "vmTrimLevel":I
    :sswitch_9
    const/4 v0, 0x1

    .line 279
    .restart local v0    # "vmTrimLevel":I
    goto :goto_d

    .line 281
    .end local v0    # "vmTrimLevel":I
    :sswitch_b
    const/4 v0, 0x2

    .line 282
    .restart local v0    # "vmTrimLevel":I
    nop

    .line 295
    :goto_d
    iget-object v1, p0, Landroid/system/virtualmachine/VirtualMachine$MemoryManagementCallbacks;->this$0:Landroid/system/virtualmachine/VirtualMachine;

    invoke-static {v1}, Landroid/system/virtualmachine/VirtualMachine;->-$$Nest$fgetmLock(Landroid/system/virtualmachine/VirtualMachine;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 297
    :try_start_14
    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachine$MemoryManagementCallbacks;->this$0:Landroid/system/virtualmachine/VirtualMachine;

    invoke-static {v2}, Landroid/system/virtualmachine/VirtualMachine;->-$$Nest$fgetmVirtualMachine(Landroid/system/virtualmachine/VirtualMachine;)Landroid/system/virtualizationservice/IVirtualMachine;

    move-result-object v2

    if-eqz v2, :cond_25

    .line 298
    iget-object v2, p0, Landroid/system/virtualmachine/VirtualMachine$MemoryManagementCallbacks;->this$0:Landroid/system/virtualmachine/VirtualMachine;

    invoke-static {v2}, Landroid/system/virtualmachine/VirtualMachine;->-$$Nest$fgetmVirtualMachine(Landroid/system/virtualmachine/VirtualMachine;)Landroid/system/virtualizationservice/IVirtualMachine;

    move-result-object v2

    invoke-interface {v2, v0}, Landroid/system/virtualizationservice/IVirtualMachine;->onTrimMemory(I)V
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_25} :catch_28
    .catchall {:try_start_14 .. :try_end_25} :catchall_26

    .line 303
    :cond_25
    goto :goto_30

    .line 304
    :catchall_26
    move-exception v2

    goto :goto_32

    .line 300
    :catch_28
    move-exception v2

    .line 302
    .local v2, "e":Ljava/lang/Exception;
    :try_start_29
    const-string v3, "VirtualMachine"

    const-string v4, "TrimMemory failed: "

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 304
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_30
    monitor-exit v1

    .line 305
    return-void

    .line 304
    :goto_32
    monitor-exit v1
    :try_end_33
    .catchall {:try_start_29 .. :try_end_33} :catchall_26

    throw v2

    :sswitch_data_34
    .sparse-switch
        0x5 -> :sswitch_b
        0xa -> :sswitch_9
        0xf -> :sswitch_7
        0x28 -> :sswitch_5
        0x3c -> :sswitch_5
        0x50 -> :sswitch_5
    .end sparse-switch
.end method
