.class Lcom/android/server/job/JobSchedulerService$ConstantsObserver;
.super Ljava/lang/Object;
.source "JobSchedulerService.java"

# interfaces
.implements Landroid/provider/DeviceConfig$OnPropertiesChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/job/JobSchedulerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ConstantsObserver"
.end annotation


# instance fields
.field private mCacheConfigChanges:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private mLastPropertiesPulled:Landroid/provider/DeviceConfig$Properties;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/android/server/job/JobSchedulerService;


# direct methods
.method private constructor <init>(Lcom/android/server/job/JobSchedulerService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 491
    iput-object p1, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 495
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->mCacheConfigChanges:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/job/JobSchedulerService;Lcom/android/server/job/JobSchedulerService$ConstantsObserver-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;-><init>(Lcom/android/server/job/JobSchedulerService;)V

    return-void
.end method


# virtual methods
.method public getValueLocked(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "key"    # Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 501
    iget-object v0, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->mLastPropertiesPulled:Landroid/provider/DeviceConfig$Properties;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 502
    return-object v1

    .line 504
    :cond_6
    iget-object v0, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->mLastPropertiesPulled:Landroid/provider/DeviceConfig$Properties;

    invoke-virtual {v0, p1, v1}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onPropertiesChanged(Landroid/provider/DeviceConfig$Properties;)V
    .registers 14
    .param p1, "properties"    # Landroid/provider/DeviceConfig$Properties;

    .line 526
    const/4 v0, 0x0

    .line 527
    .local v0, "apiQuotaScheduleUpdated":Z
    const/4 v1, 0x0

    .line 528
    .local v1, "concurrencyUpdated":Z
    const/4 v2, 0x0

    .line 529
    .local v2, "persistenceUpdated":Z
    const/4 v3, 0x0

    .line 530
    .local v3, "runtimeUpdated":Z
    const/4 v4, 0x0

    .local v4, "controller":I
    :goto_5
    iget-object v5, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v5, v5, Lcom/android/server/job/JobSchedulerService;->mControllers:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_1f

    .line 531
    iget-object v5, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v5, v5, Lcom/android/server/job/JobSchedulerService;->mControllers:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/job/controllers/StateController;

    .line 532
    .local v5, "sc":Lcom/android/server/job/controllers/StateController;
    invoke-virtual {v5}, Lcom/android/server/job/controllers/StateController;->prepareForUpdatedConstantsLocked()V

    .line 530
    .end local v5    # "sc":Lcom/android/server/job/controllers/StateController;
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_1f
    nop

    .line 535
    .end local v4    # "controller":I
    iget-object v4, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v4, v4, Lcom/android/server/job/JobSchedulerService;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 536
    :try_start_25
    iget-boolean v5, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->mCacheConfigChanges:Z

    const/4 v6, 0x0

    if-eqz v5, :cond_39

    .line 537
    const-string/jumbo v5, "jobscheduler"

    new-array v7, v6, [Ljava/lang/String;

    .line 538
    invoke-static {v5, v7}, Landroid/provider/DeviceConfig;->getProperties(Ljava/lang/String;[Ljava/lang/String;)Landroid/provider/DeviceConfig$Properties;

    move-result-object v5

    iput-object v5, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->mLastPropertiesPulled:Landroid/provider/DeviceConfig$Properties;

    goto :goto_39

    .line 635
    :catchall_36
    move-exception v5

    goto/16 :goto_327

    .line 540
    :cond_39
    :goto_39
    invoke-virtual {p1}, Landroid/provider/DeviceConfig$Properties;->getKeyset()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_41
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_302

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 541
    .local v7, "name":Ljava/lang/String;
    if-nez v7, :cond_51

    .line 542
    goto :goto_41

    .line 544
    :cond_51
    sget-boolean v9, Lcom/android/server/job/JobSchedulerService;->DEBUG:Z

    if-nez v9, :cond_59

    iget-boolean v9, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->mCacheConfigChanges:Z

    if-eqz v9, :cond_7c

    .line 545
    :cond_59
    const-string v9, "JobScheduler"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "DeviceConfig "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " changed to "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 546
    const/4 v11, 0x0

    invoke-virtual {p1, v7, v11}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 545
    invoke-static {v9, v10}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 548
    :cond_7c
    invoke-virtual {v7}, Ljava/lang/Object;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_32a

    :cond_83
    goto/16 :goto_273

    :sswitch_85
    const-string v8, "conn_prefetch_relax_frac"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x17

    goto/16 :goto_274

    :sswitch_91
    const-string/jumbo v8, "runtime_min_ui_guarantee_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x21

    goto/16 :goto_274

    :sswitch_9e
    const-string/jumbo v8, "runtime_free_quota_max_limit_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x1e

    goto/16 :goto_274

    :sswitch_ab
    const-string/jumbo v8, "runtime_min_ui_data_transfer_guarantee_buffer_factor"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x23

    goto/16 :goto_274

    :sswitch_b8
    const-string/jumbo v8, "max_cpu_only_job_batch_delay_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0xf

    goto/16 :goto_274

    :sswitch_c5
    const-string/jumbo v8, "persist_in_split_files"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x28

    goto/16 :goto_274

    :sswitch_d2
    const-string v8, "aq_schedule_throw_exception"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/4 v8, 0x5

    goto/16 :goto_274

    :sswitch_dd
    const-string/jumbo v8, "system_stop_to_failure_ratio"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x15

    goto/16 :goto_274

    :sswitch_ea
    const-string/jumbo v8, "min_ready_non_active_jobs_count"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0xe

    goto/16 :goto_274

    :sswitch_f7
    const-string v8, "conn_max_connectivity_job_batch_delay_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x19

    goto/16 :goto_274

    :sswitch_103
    const-string/jumbo v8, "runtime_cumulative_ui_limit_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x25

    goto/16 :goto_274

    :sswitch_110
    const-string/jumbo v8, "min_linear_backoff_time_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x13

    goto/16 :goto_274

    :sswitch_11d
    const-string v8, "es_u_timeout_ej_count"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/4 v8, 0x7

    goto/16 :goto_274

    :sswitch_128
    const-string v8, "es_u_timeout_window_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0xa

    goto/16 :goto_274

    :sswitch_134
    const-string v8, "es_u_timeout_reg_count"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x8

    goto/16 :goto_274

    :sswitch_140
    const-string/jumbo v8, "heavy_use_factor"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x11

    goto/16 :goto_274

    :sswitch_14d
    const-string/jumbo v8, "min_exp_backoff_time_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x14

    goto/16 :goto_274

    :sswitch_15a
    const-string v8, "es_u_timeout_uij_count"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/4 v8, 0x6

    goto/16 :goto_274

    :sswitch_165
    const-string/jumbo v8, "runtime_use_data_estimates_for_limits"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x26

    goto/16 :goto_274

    :sswitch_172
    const-string/jumbo v8, "max_non_active_job_batch_delay_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x10

    goto/16 :goto_274

    :sswitch_17f
    const-string v8, "conn_congestion_delay_frac"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x16

    goto/16 :goto_274

    :sswitch_18b
    const-string v8, "aq_schedule_return_failure"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/4 v8, 0x4

    goto/16 :goto_274

    :sswitch_196
    const-string v8, "es_u_anr_window_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0xc

    goto/16 :goto_274

    :sswitch_1a2
    const-string/jumbo v8, "max_num_persisted_job_work_items"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x27

    goto/16 :goto_274

    :sswitch_1af
    const-string v8, "conn_low_signal_strength_relax_frac"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x18

    goto/16 :goto_274

    :sswitch_1bb
    const-string/jumbo v8, "runtime_min_ui_data_transfer_guarantee_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x24

    goto/16 :goto_274

    :sswitch_1c8
    const-string v8, "es_u_anr_count"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0xb

    goto/16 :goto_274

    :sswitch_1d4
    const-string/jumbo v8, "moderate_use_factor"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x12

    goto/16 :goto_274

    :sswitch_1e1
    const-string/jumbo v8, "runtime_ui_limit_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x22

    goto/16 :goto_274

    :sswitch_1ee
    const-string/jumbo v8, "min_ready_cpu_only_jobs_count"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0xd

    goto/16 :goto_274

    :sswitch_1fb
    const-string/jumbo v8, "runtime_min_guarantee_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x1f

    goto/16 :goto_274

    :sswitch_208
    const-string v8, "conn_transport_batch_threshold"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x1a

    goto :goto_274

    :sswitch_213
    const-string v8, "aq_schedule_window_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/4 v8, 0x3

    goto :goto_274

    :sswitch_21d
    const-string v9, "enable_execution_safeguards_udc"

    invoke-virtual {v7, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_83

    goto :goto_274

    :sswitch_226
    const-string v8, "conn_update_all_jobs_min_interval_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x1c

    goto :goto_274

    :sswitch_231
    const-string/jumbo v8, "prefetch_force_batch_relax_threshold_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x1d

    goto :goto_274

    :sswitch_23d
    const-string v8, "conn_use_cell_signal_strength"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x1b

    goto :goto_274

    :sswitch_248
    const-string/jumbo v8, "runtime_min_ej_guarantee_ms"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x20

    goto :goto_274

    :sswitch_254
    const-string v8, "enable_api_quotas"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    move v8, v6

    goto :goto_274

    :sswitch_25e
    const-string v8, "aq_schedule_count"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/4 v8, 0x2

    goto :goto_274

    :sswitch_268
    const-string v8, "es_u_timeout_total_count"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const/16 v8, 0x9

    goto :goto_274

    :goto_273
    const/4 v8, -0x1

    :goto_274
    packed-switch v8, :pswitch_data_3d0

    .line 618
    const-string v8, "concurrency_"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_28b

    if-nez v1, :cond_28b

    .line 620
    iget-object v8, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v8, v8, Lcom/android/server/job/JobSchedulerService;->mConcurrencyManager:Lcom/android/server/job/JobConcurrencyManager;

    invoke-virtual {v8}, Lcom/android/server/job/JobConcurrencyManager;->updateConfigLocked()V

    .line 621
    const/4 v1, 0x1

    goto/16 :goto_300

    .line 623
    :cond_28b
    const/4 v8, 0x0

    .local v8, "ctrlr":I
    :goto_28c
    iget-object v9, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v9, v9, Lcom/android/server/job/JobSchedulerService;->mControllers:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_300

    .line 624
    iget-object v9, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v9, v9, Lcom/android/server/job/JobSchedulerService;->mControllers:Ljava/util/List;

    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/job/controllers/StateController;

    .line 625
    .local v9, "sc":Lcom/android/server/job/controllers/StateController;
    invoke-virtual {v9, p1, v7}, Lcom/android/server/job/controllers/StateController;->processConstantLocked(Landroid/provider/DeviceConfig$Properties;Ljava/lang/String;)V

    .line 623
    .end local v9    # "sc":Lcom/android/server/job/controllers/StateController;
    add-int/lit8 v8, v8, 0x1

    goto :goto_28c

    .line 611
    .end local v8    # "ctrlr":I
    :pswitch_2a6
    if-nez v2, :cond_300

    .line 612
    iget-object v8, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v8, v8, Lcom/android/server/job/JobSchedulerService;->mConstants:Lcom/android/server/job/JobSchedulerService$Constants;

    invoke-static {v8}, Lcom/android/server/job/JobSchedulerService$Constants;->-$$Nest$mupdatePersistingConstantsLocked(Lcom/android/server/job/JobSchedulerService$Constants;)V

    .line 613
    iget-object v8, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v8, v8, Lcom/android/server/job/JobSchedulerService;->mJobs:Lcom/android/server/job/JobStore;

    iget-object v9, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v9, v9, Lcom/android/server/job/JobSchedulerService;->mConstants:Lcom/android/server/job/JobSchedulerService$Constants;

    iget-boolean v9, v9, Lcom/android/server/job/JobSchedulerService$Constants;->PERSIST_IN_SPLIT_FILES:Z

    invoke-virtual {v8, v9}, Lcom/android/server/job/JobStore;->setUseSplitFiles(Z)V

    .line 614
    const/4 v2, 0x1

    goto :goto_300

    .line 604
    :pswitch_2be
    if-nez v3, :cond_300

    .line 605
    iget-object v8, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v8, v8, Lcom/android/server/job/JobSchedulerService;->mConstants:Lcom/android/server/job/JobSchedulerService$Constants;

    invoke-static {v8}, Lcom/android/server/job/JobSchedulerService$Constants;->-$$Nest$mupdateRuntimeConstantsLocked(Lcom/android/server/job/JobSchedulerService$Constants;)V

    .line 606
    const/4 v3, 0x1

    goto :goto_300

    .line 593
    :pswitch_2c9
    iget-object v8, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v8, v8, Lcom/android/server/job/JobSchedulerService;->mConstants:Lcom/android/server/job/JobSchedulerService$Constants;

    invoke-static {v8}, Lcom/android/server/job/JobSchedulerService$Constants;->-$$Nest$mupdatePrefetchConstantsLocked(Lcom/android/server/job/JobSchedulerService$Constants;)V

    .line 594
    goto :goto_300

    .line 590
    :pswitch_2d1
    iget-object v8, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v8, v8, Lcom/android/server/job/JobSchedulerService;->mConstants:Lcom/android/server/job/JobSchedulerService$Constants;

    invoke-static {v8}, Lcom/android/server/job/JobSchedulerService$Constants;->-$$Nest$mupdateConnectivityConstantsLocked(Lcom/android/server/job/JobSchedulerService$Constants;)V

    .line 591
    goto :goto_300

    .line 581
    :pswitch_2d9
    iget-object v8, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v8, v8, Lcom/android/server/job/JobSchedulerService;->mConstants:Lcom/android/server/job/JobSchedulerService$Constants;

    invoke-static {v8}, Lcom/android/server/job/JobSchedulerService$Constants;->-$$Nest$mupdateBackoffConstantsLocked(Lcom/android/server/job/JobSchedulerService$Constants;)V

    .line 582
    goto :goto_300

    .line 576
    :pswitch_2e1
    iget-object v8, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v8, v8, Lcom/android/server/job/JobSchedulerService;->mConstants:Lcom/android/server/job/JobSchedulerService$Constants;

    invoke-static {v8}, Lcom/android/server/job/JobSchedulerService$Constants;->-$$Nest$mupdateUseFactorConstantsLocked(Lcom/android/server/job/JobSchedulerService$Constants;)V

    .line 577
    goto :goto_300

    .line 572
    :pswitch_2e9
    iget-object v8, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v8, v8, Lcom/android/server/job/JobSchedulerService;->mConstants:Lcom/android/server/job/JobSchedulerService$Constants;

    invoke-static {v8}, Lcom/android/server/job/JobSchedulerService$Constants;->-$$Nest$mupdateBatchingConstantsLocked(Lcom/android/server/job/JobSchedulerService$Constants;)V

    .line 573
    goto :goto_300

    .line 562
    :pswitch_2f1
    if-nez v0, :cond_300

    .line 563
    iget-object v8, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v8, v8, Lcom/android/server/job/JobSchedulerService;->mConstants:Lcom/android/server/job/JobSchedulerService$Constants;

    invoke-static {v8}, Lcom/android/server/job/JobSchedulerService$Constants;->-$$Nest$mupdateApiQuotaConstantsLocked(Lcom/android/server/job/JobSchedulerService$Constants;)V

    .line 564
    iget-object v8, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-virtual {v8}, Lcom/android/server/job/JobSchedulerService;->updateQuotaTracker()V

    .line 565
    const/4 v0, 0x1

    .line 630
    .end local v7    # "name":Ljava/lang/String;
    :cond_300
    :goto_300
    goto/16 :goto_41

    .line 631
    :cond_302
    const/4 v5, 0x0

    .local v5, "controller":I
    :goto_303
    iget-object v6, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v6, v6, Lcom/android/server/job/JobSchedulerService;->mControllers:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_31d

    .line 632
    iget-object v6, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v6, v6, Lcom/android/server/job/JobSchedulerService;->mControllers:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/job/controllers/StateController;

    .line 633
    .local v6, "sc":Lcom/android/server/job/controllers/StateController;
    invoke-virtual {v6}, Lcom/android/server/job/controllers/StateController;->onConstantsUpdatedLocked()V

    .line 631
    .end local v6    # "sc":Lcom/android/server/job/controllers/StateController;
    add-int/lit8 v5, v5, 0x1

    goto :goto_303

    :cond_31d
    nop

    .line 635
    .end local v5    # "controller":I
    monitor-exit v4
    :try_end_31f
    .catchall {:try_start_25 .. :try_end_31f} :catchall_36

    .line 637
    iget-object v4, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v4, v4, Lcom/android/server/job/JobSchedulerService;->mHandler:Lcom/android/server/job/JobSchedulerService$JobHandler;

    invoke-virtual {v4, v8}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 638
    return-void

    .line 635
    :goto_327
    :try_start_327
    monitor-exit v4
    :try_end_328
    .catchall {:try_start_327 .. :try_end_328} :catchall_36

    throw v5

    nop

    :sswitch_data_32a
    .sparse-switch
        -0x6e1c1925 -> :sswitch_268
        -0x6a91caaa -> :sswitch_25e
        -0x61ffed04 -> :sswitch_254
        -0x57ab4ebd -> :sswitch_248
        -0x4e49277a -> :sswitch_23d
        -0x4bd6b576 -> :sswitch_231
        -0x48789375 -> :sswitch_226
        -0x472b630d -> :sswitch_21d
        -0x3f51c6e4 -> :sswitch_213
        -0x38d906c3 -> :sswitch_208
        -0x3816e2ef -> :sswitch_1fb
        -0x34c37a87 -> :sswitch_1ee
        -0x2fdd43f2 -> :sswitch_1e1
        -0x2b109c3d -> :sswitch_1d4
        -0x28f70f26 -> :sswitch_1c8
        -0x2074138d -> :sswitch_1bb
        -0x1d5723de -> :sswitch_1af
        -0x1673d94c -> :sswitch_1a2
        -0x8486d60 -> :sswitch_196
        -0x6861eec -> :sswitch_18b
        -0x36a3a91 -> :sswitch_17f
        -0x2ba94ab -> :sswitch_172
        0xcb38358 -> :sswitch_165
        0xddf302d -> :sswitch_15a
        0xfb016b2 -> :sswitch_14d
        0x11402d7f -> :sswitch_140
        0x12da7deb -> :sswitch_134
        0x1335a09c -> :sswitch_128
        0x185b7bce -> :sswitch_11d
        0x2a4571b4 -> :sswitch_110
        0x306220f0 -> :sswitch_103
        0x39707b23 -> :sswitch_f7
        0x3be1abc4 -> :sswitch_ea
        0x46a7f6df -> :sswitch_dd
        0x46ad01bd -> :sswitch_d2
        0x4da62ac3 -> :sswitch_c5
        0x4e8bc38a -> :sswitch_b8
        0x5343e941 -> :sswitch_ab
        0x57aac0d8 -> :sswitch_9e
        0x642d8bb4 -> :sswitch_91
        0x64e397f2 -> :sswitch_85
    .end sparse-switch

    :pswitch_data_3d0
    .packed-switch 0x0
        :pswitch_2f1
        :pswitch_2f1
        :pswitch_2f1
        :pswitch_2f1
        :pswitch_2f1
        :pswitch_2f1
        :pswitch_2f1
        :pswitch_2f1
        :pswitch_2f1
        :pswitch_2f1
        :pswitch_2f1
        :pswitch_2f1
        :pswitch_2f1
        :pswitch_2e9
        :pswitch_2e9
        :pswitch_2e9
        :pswitch_2e9
        :pswitch_2e1
        :pswitch_2e1
        :pswitch_2d9
        :pswitch_2d9
        :pswitch_2d9
        :pswitch_2d1
        :pswitch_2d1
        :pswitch_2d1
        :pswitch_2d1
        :pswitch_2d1
        :pswitch_2d1
        :pswitch_2d1
        :pswitch_2c9
        :pswitch_2be
        :pswitch_2be
        :pswitch_2be
        :pswitch_2be
        :pswitch_2be
        :pswitch_2be
        :pswitch_2be
        :pswitch_2be
        :pswitch_2be
        :pswitch_2a6
        :pswitch_2a6
    .end packed-switch
.end method

.method public setCacheConfigChangesLocked(Z)V
    .registers 4
    .param p1, "enabled"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 509
    if-eqz p1, :cond_13

    iget-boolean v0, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->mCacheConfigChanges:Z

    if-nez v0, :cond_13

    .line 510
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 511
    const-string/jumbo v1, "jobscheduler"

    invoke-static {v1, v0}, Landroid/provider/DeviceConfig;->getProperties(Ljava/lang/String;[Ljava/lang/String;)Landroid/provider/DeviceConfig$Properties;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->mLastPropertiesPulled:Landroid/provider/DeviceConfig$Properties;

    goto :goto_16

    .line 513
    :cond_13
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->mLastPropertiesPulled:Landroid/provider/DeviceConfig$Properties;

    .line 515
    :goto_16
    iput-boolean p1, p0, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->mCacheConfigChanges:Z

    .line 516
    return-void
.end method

.method public start()V
    .registers 3

    .line 519
    nop

    .line 520
    invoke-static {}, Lcom/android/server/AppSchedulingModuleThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    .line 519
    const-string/jumbo v1, "jobscheduler"

    invoke-static {v1, v0, p0}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    .line 521
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/provider/DeviceConfig;->getProperties(Ljava/lang/String;[Ljava/lang/String;)Landroid/provider/DeviceConfig$Properties;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/job/JobSchedulerService$ConstantsObserver;->onPropertiesChanged(Landroid/provider/DeviceConfig$Properties;)V

    .line 522
    return-void
.end method
