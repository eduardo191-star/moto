.class Lcom/android/server/am/ActivityManagerConstants$1;
.super Ljava/lang/Object;
.source "ActivityManagerConstants.java"

# interfaces
.implements Landroid/provider/DeviceConfig$OnPropertiesChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/am/ActivityManagerConstants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/am/ActivityManagerConstants;


# direct methods
.method constructor <init>(Lcom/android/server/am/ActivityManagerConstants;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/am/ActivityManagerConstants;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1196
    iput-object p1, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPropertiesChanged(Landroid/provider/DeviceConfig$Properties;)V
    .registers 5
    .param p1, "properties"    # Landroid/provider/DeviceConfig$Properties;

    .line 1199
    invoke-virtual {p1}, Landroid/provider/DeviceConfig$Properties;->getKeyset()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4e4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1200
    .local v1, "name":Ljava/lang/String;
    if-nez v1, :cond_17

    .line 1201
    return-void

    .line 1203
    :cond_17
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_4e6

    :cond_1e
    goto/16 :goto_34a

    :sswitch_20
    const-string v2, "binder_heavy_hitter_auto_sampler_batchsize"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x17

    goto/16 :goto_34b

    :sswitch_2c
    const-string/jumbo v2, "service_bind_almost_perceptible_timeout_ms"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x2b

    goto/16 :goto_34b

    :sswitch_39
    const-string v2, "binder_heavy_hitter_watcher_threshold"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x15

    goto/16 :goto_34b

    :sswitch_45
    const-string v2, "deferred_fgs_notification_interval_for_short"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0xa

    goto/16 :goto_34b

    :sswitch_51
    const-string v2, "fgs_start_foreground_timeout"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x1d

    goto/16 :goto_34b

    :sswitch_5d
    const-string v2, "binder_heavy_hitter_auto_sampler_enabled"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x16

    goto/16 :goto_34b

    :sswitch_69
    const-string/jumbo v2, "use_tiered_cached_adj"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x3c

    goto/16 :goto_34b

    :sswitch_76
    const-string v2, "binder_heavy_hitter_auto_sampler_threshold"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x18

    goto/16 :goto_34b

    :sswitch_82
    const-string/jumbo v2, "proc_state_debug_uids"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x40

    goto/16 :goto_34b

    :sswitch_8f
    const-string/jumbo v2, "follow_up_oomadj_update_wait_duration"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x41

    goto/16 :goto_34b

    :sswitch_9c
    const-string v2, "enable_wait_for_finish_attach_application"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x3a

    goto/16 :goto_34b

    :sswitch_a8
    const-string v2, "deferred_fgs_notifications_enabled"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/4 v2, 0x6

    goto/16 :goto_34b

    :sswitch_b3
    const-string v2, "extra_delay_svc_restart_mem_pressure"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x24

    goto/16 :goto_34b

    :sswitch_bf
    const-string v2, "disable_app_profiler_pss_profiling"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x3e

    goto/16 :goto_34b

    :sswitch_cb
    const-string/jumbo v2, "media_processing_fgs_timeout_duration"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x33

    goto/16 :goto_34b

    :sswitch_d8
    const-string/jumbo v2, "short_fgs_proc_state_extra_wait_duration"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x32

    goto/16 :goto_34b

    :sswitch_e5
    const-string/jumbo v2, "kill_bg_restricted_cached_idle"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x21

    goto/16 :goto_34b

    :sswitch_f2
    const-string v2, "boot_time_temp_allowlist_duration"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x1a

    goto/16 :goto_34b

    :sswitch_fe
    const-string/jumbo v2, "low_swap_threshold_percent"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x38

    goto/16 :goto_34b

    :sswitch_10b
    const-string v2, "fg_to_bg_fgs_grace_duration"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x1b

    goto/16 :goto_34b

    :sswitch_117
    const-string/jumbo v2, "no_kill_cached_processes_until_boot_completed"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x2c

    goto/16 :goto_34b

    :sswitch_124
    const-string v2, "default_fgs_starts_restriction_check_caller_target_sdk"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/4 v2, 0x5

    goto/16 :goto_34b

    :sswitch_12f
    const-string v2, "deferred_fgs_notification_exclusion_time"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x9

    goto/16 :goto_34b

    :sswitch_13b
    const-string v2, "enable_extra_delay_svc_restart_mem_pressure"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x25

    goto/16 :goto_34b

    :sswitch_147
    const-string/jumbo v2, "system_exempt_power_restrictions_enabled"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0xc

    goto/16 :goto_34b

    :sswitch_154
    const-string/jumbo v2, "proactive_kills_enabled"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x37

    goto/16 :goto_34b

    :sswitch_161
    const-string/jumbo v2, "tiered_cached_adj_decay_time"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x3d

    goto/16 :goto_34b

    :sswitch_16e
    const-string v2, "defer_boot_completed_broadcast"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x28

    goto/16 :goto_34b

    :sswitch_17a
    const-string v2, "fgs_crash_extra_wait_duration"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x36

    goto/16 :goto_34b

    :sswitch_186
    const-string/jumbo v2, "imperceptible_kill_exempt_packages"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0xf

    goto/16 :goto_34b

    :sswitch_193
    const-string/jumbo v2, "top_to_fgs_grace_duration"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x39

    goto/16 :goto_34b

    :sswitch_1a0
    const-string v2, "deferred_fgs_notifications_api_gated"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/4 v2, 0x7

    goto/16 :goto_34b

    :sswitch_1ab
    const-string/jumbo v2, "no_kill_cached_processes_post_boot_completed_duration_millis"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x2d

    goto/16 :goto_34b

    :sswitch_1b8
    const-string/jumbo v2, "push_messaging_over_quota_behavior"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0xd

    goto/16 :goto_34b

    :sswitch_1c5
    const-string v2, "binder_heavy_hitter_watcher_enabled"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x13

    goto/16 :goto_34b

    :sswitch_1d1
    const-string v2, "default_fgs_starts_restriction_notification_enabled"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/4 v2, 0x4

    goto/16 :goto_34b

    :sswitch_1dc
    const-string v2, "fgs_start_allowed_log_sample_rate"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x1f

    goto/16 :goto_34b

    :sswitch_1e8
    const-string/jumbo v2, "pss_to_rss_threshold_modifier"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x3f

    goto/16 :goto_34b

    :sswitch_1f5
    const-string/jumbo v2, "service_start_foreground_timeout_ms"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x29

    goto/16 :goto_34b

    :sswitch_202
    const-string v2, "fgs_atom_sample_rate"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x1e

    goto/16 :goto_34b

    :sswitch_20e
    const-string/jumbo v2, "prioritize_alarm_broadcasts"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x27

    goto/16 :goto_34b

    :sswitch_21b
    const-string/jumbo v2, "process_kill_timeout"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x26

    goto/16 :goto_34b

    :sswitch_228
    const-string/jumbo v2, "min_assoc_log_duration"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x12

    goto/16 :goto_34b

    :sswitch_235
    const-string/jumbo v2, "network_access_timeout_ms"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x2f

    goto/16 :goto_34b

    :sswitch_242
    const-string v2, "data_sync_fgs_timeout_duration"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x34

    goto/16 :goto_34b

    :sswitch_24e
    const-string/jumbo v2, "max_empty_time_millis"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x2e

    goto/16 :goto_34b

    :sswitch_25b
    const-string/jumbo v2, "max_cached_processes"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/4 v2, 0x0

    goto/16 :goto_34b

    :sswitch_267
    const-string/jumbo v2, "force_bg_check_on_restricted"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x11

    goto/16 :goto_34b

    :sswitch_274
    const-string v2, "default_background_fgs_starts_restriction_enabled"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/4 v2, 0x2

    goto/16 :goto_34b

    :sswitch_27f
    const-string/jumbo v2, "short_fgs_timeout_duration"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x31

    goto/16 :goto_34b

    :sswitch_28c
    const-string/jumbo v2, "max_phantom_processes"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x19

    goto/16 :goto_34b

    :sswitch_299
    const-string v2, "deferred_fgs_notification_interval"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x8

    goto/16 :goto_34b

    :sswitch_2a5
    const-string/jumbo v2, "max_previous_time"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x3b

    goto/16 :goto_34b

    :sswitch_2b2
    const-string/jumbo v2, "oomadj_update_policy"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0xe

    goto/16 :goto_34b

    :sswitch_2bf
    const-string/jumbo v2, "vis_to_invis_uij_schedule_grace_duration"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x1c

    goto/16 :goto_34b

    :sswitch_2cc
    const-string/jumbo v2, "max_service_connections_per_process"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x30

    goto/16 :goto_34b

    :sswitch_2d9
    const-string v2, "deferred_fgs_notification_exclusion_time_for_short"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0xb

    goto/16 :goto_34b

    :sswitch_2e5
    const-string v2, "fgs_start_denied_log_sample_rate"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x20

    goto :goto_34b

    :sswitch_2f0
    const-string v2, "fgs_allow_opt_out"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x23

    goto :goto_34b

    :sswitch_2fb
    const-string v2, "default_background_activity_starts_enabled"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/4 v2, 0x1

    goto :goto_34b

    :sswitch_305
    const-string v2, "binder_heavy_hitter_watcher_batchsize"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x14

    goto :goto_34b

    :sswitch_310
    const-string/jumbo v2, "service_start_foreground_anr_delay_ms"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x2a

    goto :goto_34b

    :sswitch_31c
    const-string v2, "default_fgs_starts_restriction_enabled"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/4 v2, 0x3

    goto :goto_34b

    :sswitch_326
    const-string/jumbo v2, "kill_bg_restricted_cached_idle_settle_time"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x22

    goto :goto_34b

    :sswitch_332
    const-string/jumbo v2, "short_fgs_anr_extra_wait_duration"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x35

    goto :goto_34b

    :sswitch_33e
    const-string/jumbo v2, "imperceptible_kill_exempt_proc_states"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x10

    goto :goto_34b

    :goto_34a
    const/4 v2, -0x1

    :goto_34b
    packed-switch v2, :pswitch_data_5f0

    .line 1389
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2, v1}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFGSPermissionEnforcementFlagsIfNecessary(Lcom/android/server/am/ActivityManagerConstants;Ljava/lang/String;)V

    goto/16 :goto_4e2

    .line 1386
    :pswitch_355
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFollowUpOomAdjUpdateWaitDuration(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1387
    goto/16 :goto_4e2

    .line 1383
    :pswitch_35c
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateProcStateDebugUids(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1384
    goto/16 :goto_4e2

    .line 1380
    :pswitch_363
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdatePssToRssThresholdModifier(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1381
    goto/16 :goto_4e2

    .line 1377
    :pswitch_36a
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateDisableAppProfilerPssProfiling(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1378
    goto/16 :goto_4e2

    .line 1374
    :pswitch_371
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateUseTieredCachedAdj(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1375
    goto/16 :goto_4e2

    .line 1370
    :pswitch_378
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateMaxPreviousTime(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1371
    goto/16 :goto_4e2

    .line 1367
    :pswitch_37f
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateEnableWaitForFinishAttachApplication(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1368
    goto/16 :goto_4e2

    .line 1364
    :pswitch_386
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateTopToFgsGraceDuration(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1365
    goto/16 :goto_4e2

    .line 1361
    :pswitch_38d
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateLowSwapThresholdPercent(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1362
    goto/16 :goto_4e2

    .line 1358
    :pswitch_394
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateProactiveKillsEnabled(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1359
    goto/16 :goto_4e2

    .line 1355
    :pswitch_39b
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgsCrashExtraWaitDuration(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1356
    goto/16 :goto_4e2

    .line 1352
    :pswitch_3a2
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateShortFgsAnrExtraWaitDuration(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1353
    goto/16 :goto_4e2

    .line 1349
    :pswitch_3a9
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateDataSyncFgsTimeoutDuration(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1350
    goto/16 :goto_4e2

    .line 1346
    :pswitch_3b0
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateMediaProcessingFgsTimeoutDuration(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1347
    goto/16 :goto_4e2

    .line 1343
    :pswitch_3b7
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateShortFgsProcStateExtraWaitDuration(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1344
    goto/16 :goto_4e2

    .line 1340
    :pswitch_3be
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateShortFgsTimeoutDuration(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1341
    goto/16 :goto_4e2

    .line 1337
    :pswitch_3c5
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateMaxServiceConnectionsPerProcess(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1338
    goto/16 :goto_4e2

    .line 1334
    :pswitch_3cc
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateNetworkAccessTimeoutMs(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1335
    goto/16 :goto_4e2

    .line 1331
    :pswitch_3d3
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateMaxEmptyTimeMillis(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1332
    goto/16 :goto_4e2

    .line 1328
    :pswitch_3da
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateNoKillCachedProcessesPostBootCompletedDurationMillis(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1329
    goto/16 :goto_4e2

    .line 1325
    :pswitch_3e1
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateNoKillCachedProcessesUntilBootCompleted(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1326
    goto/16 :goto_4e2

    .line 1322
    :pswitch_3e8
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateServiceBindAlmostPerceptibleTimeoutMs(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1323
    goto/16 :goto_4e2

    .line 1319
    :pswitch_3ef
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateServiceStartForegroundAnrDealyMs(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1320
    goto/16 :goto_4e2

    .line 1316
    :pswitch_3f6
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateServiceStartForegroundTimeoutMs(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1317
    goto/16 :goto_4e2

    .line 1313
    :pswitch_3fd
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateDeferBootCompletedBroadcast(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1314
    goto/16 :goto_4e2

    .line 1310
    :pswitch_404
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdatePrioritizeAlarmBroadcasts(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1311
    goto/16 :goto_4e2

    .line 1307
    :pswitch_40b
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateProcessKillTimeout(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1308
    goto/16 :goto_4e2

    .line 1304
    :pswitch_412
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateEnableExtraServiceRestartDelayOnMemPressure(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1305
    goto/16 :goto_4e2

    .line 1301
    :pswitch_419
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateExtraServiceRestartDelayOnMemPressure(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1302
    goto/16 :goto_4e2

    .line 1298
    :pswitch_420
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgsAllowOptOut(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1299
    goto/16 :goto_4e2

    .line 1295
    :pswitch_427
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateKillBgRestrictedCachedIdleSettleTime(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1296
    goto/16 :goto_4e2

    .line 1292
    :pswitch_42e
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateKillBgRestrictedCachedIdle(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1293
    goto/16 :goto_4e2

    .line 1289
    :pswitch_435
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgsStartDeniedLogSamplePercent(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1290
    goto/16 :goto_4e2

    .line 1286
    :pswitch_43c
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgsStartAllowedLogSamplePercent(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1287
    goto/16 :goto_4e2

    .line 1283
    :pswitch_443
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgsAtomSamplePercent(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1284
    goto/16 :goto_4e2

    .line 1280
    :pswitch_44a
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgsStartForegroundTimeout(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1281
    goto/16 :goto_4e2

    .line 1277
    :pswitch_451
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgToBgFgsGraceDuration(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1278
    goto/16 :goto_4e2

    .line 1274
    :pswitch_458
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgToBgFgsGraceDuration(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1275
    goto/16 :goto_4e2

    .line 1271
    :pswitch_45f
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateBootTimeTempAllowListDuration(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1272
    goto/16 :goto_4e2

    .line 1268
    :pswitch_466
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateMaxPhantomProcesses(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1269
    goto/16 :goto_4e2

    .line 1265
    :pswitch_46d
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateBinderHeavyHitterWatcher(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1266
    goto/16 :goto_4e2

    .line 1257
    :pswitch_474
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateMinAssocLogDuration(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1258
    goto/16 :goto_4e2

    .line 1254
    :pswitch_47b
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateForceRestrictedBackgroundCheck(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1255
    goto/16 :goto_4e2

    .line 1251
    :pswitch_482
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateImperceptibleKillExemptions(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1252
    goto :goto_4e2

    .line 1247
    :pswitch_488
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateOomAdjUpdatePolicy(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1248
    goto :goto_4e2

    .line 1244
    :pswitch_48e
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdatePushMessagingOverQuotaBehavior(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1245
    goto :goto_4e2

    .line 1241
    :pswitch_494
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateSystemExemptPowerRestrictionsEnabled(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1242
    goto :goto_4e2

    .line 1238
    :pswitch_49a
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgsNotificationDeferralExclusionTimeForShort(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1239
    goto :goto_4e2

    .line 1235
    :pswitch_4a0
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgsNotificationDeferralIntervalForShort(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1236
    goto :goto_4e2

    .line 1232
    :pswitch_4a6
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgsNotificationDeferralExclusionTime(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1233
    goto :goto_4e2

    .line 1229
    :pswitch_4ac
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgsNotificationDeferralInterval(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1230
    goto :goto_4e2

    .line 1226
    :pswitch_4b2
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgsNotificationDeferralApiGated(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1227
    goto :goto_4e2

    .line 1223
    :pswitch_4b8
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgsNotificationDeferralEnable(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1224
    goto :goto_4e2

    .line 1220
    :pswitch_4be
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgsStartsRestrictionCheckCallerTargetSdk(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1221
    goto :goto_4e2

    .line 1217
    :pswitch_4c4
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgsStartsRestrictionNotification(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1218
    goto :goto_4e2

    .line 1214
    :pswitch_4ca
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateFgsStartsRestriction(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1215
    goto :goto_4e2

    .line 1211
    :pswitch_4d0
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateBackgroundFgsStartsRestriction(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1212
    goto :goto_4e2

    .line 1208
    :pswitch_4d6
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateBackgroundActivityStarts(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1209
    goto :goto_4e2

    .line 1205
    :pswitch_4dc
    iget-object v2, p0, Lcom/android/server/am/ActivityManagerConstants$1;->this$0:Lcom/android/server/am/ActivityManagerConstants;

    invoke-static {v2}, Lcom/android/server/am/ActivityManagerConstants;->-$$Nest$mupdateMaxCachedProcesses(Lcom/android/server/am/ActivityManagerConstants;)V

    .line 1206
    nop

    .line 1392
    .end local v1    # "name":Ljava/lang/String;
    :goto_4e2
    goto/16 :goto_8

    .line 1393
    :cond_4e4
    return-void

    nop

    :sswitch_data_4e6
    .sparse-switch
        -0x7ba4b562 -> :sswitch_33e
        -0x798468db -> :sswitch_332
        -0x76fa06f8 -> :sswitch_326
        -0x719878d5 -> :sswitch_31c
        -0x71781c6f -> :sswitch_310
        -0x6d209d2c -> :sswitch_305
        -0x6a37b8d0 -> :sswitch_2fb
        -0x62f6cce1 -> :sswitch_2f0
        -0x61c0c900 -> :sswitch_2e5
        -0x5f5f6d14 -> :sswitch_2d9
        -0x58658d02 -> :sswitch_2cc
        -0x569d8d6f -> :sswitch_2bf
        -0x53dc231d -> :sswitch_2b2
        -0x4f213486 -> :sswitch_2a5
        -0x4db39f74 -> :sswitch_299
        -0x48c35170 -> :sswitch_28c
        -0x4852209e -> :sswitch_27f
        -0x476d69e0 -> :sswitch_274
        -0x47037762 -> :sswitch_267
        -0x41254a05 -> :sswitch_25b
        -0x3eef3615 -> :sswitch_24e
        -0x3daa35b2 -> :sswitch_242
        -0x397974d2 -> :sswitch_235
        -0x3099a4da -> :sswitch_228
        -0x2ddb96b0 -> :sswitch_21b
        -0x2b65dd00 -> :sswitch_20e
        -0x28b1facc -> :sswitch_202
        -0x226e8ce7 -> :sswitch_1f5
        -0x1f869333 -> :sswitch_1e8
        -0x1ac3af47 -> :sswitch_1dc
        -0x13aa2fbd -> :sswitch_1d1
        -0x116849e6 -> :sswitch_1c5
        -0xf17951c -> :sswitch_1b8
        -0xd5a912d -> :sswitch_1ab
        -0xceeb9d0 -> :sswitch_1a0
        -0x502f0de -> :sswitch_193
        -0x2e7b9c6 -> :sswitch_186
        -0xa23b96 -> :sswitch_17a
        0x14ce72d -> :sswitch_16e
        0x47243c9 -> :sswitch_161
        0x61ee68b -> :sswitch_154
        0xa61fe73 -> :sswitch_147
        0x105030a5 -> :sswitch_13b
        0x257a0925 -> :sswitch_12f
        0x34db0a33 -> :sswitch_124
        0x350b53bb -> :sswitch_117
        0x39ca177c -> :sswitch_10b
        0x425eee10 -> :sswitch_fe
        0x45611472 -> :sswitch_f2
        0x477b2286 -> :sswitch_e5
        0x49dfc388 -> :sswitch_d8
        0x4d171cd0 -> :sswitch_cb
        0x4f9e4f36 -> :sswitch_bf
        0x50949369 -> :sswitch_b3
        0x524459dd -> :sswitch_a8
        0x5611b47e -> :sswitch_9c
        0x58bdb2f7 -> :sswitch_8f
        0x59f1b6c6 -> :sswitch_82
        0x59fe4888 -> :sswitch_76
        0x5e055050 -> :sswitch_69
        0x5f40529e -> :sswitch_5d
        0x60f0152f -> :sswitch_51
        0x6fb61593 -> :sswitch_45
        0x710abd04 -> :sswitch_39
        0x7805f2e7 -> :sswitch_2c
        0x7bd2ee58 -> :sswitch_20
    .end sparse-switch

    :pswitch_data_5f0
    .packed-switch 0x0
        :pswitch_4dc
        :pswitch_4d6
        :pswitch_4d0
        :pswitch_4ca
        :pswitch_4c4
        :pswitch_4be
        :pswitch_4b8
        :pswitch_4b2
        :pswitch_4ac
        :pswitch_4a6
        :pswitch_4a0
        :pswitch_49a
        :pswitch_494
        :pswitch_48e
        :pswitch_488
        :pswitch_482
        :pswitch_482
        :pswitch_47b
        :pswitch_474
        :pswitch_46d
        :pswitch_46d
        :pswitch_46d
        :pswitch_46d
        :pswitch_46d
        :pswitch_46d
        :pswitch_466
        :pswitch_45f
        :pswitch_458
        :pswitch_451
        :pswitch_44a
        :pswitch_443
        :pswitch_43c
        :pswitch_435
        :pswitch_42e
        :pswitch_427
        :pswitch_420
        :pswitch_419
        :pswitch_412
        :pswitch_40b
        :pswitch_404
        :pswitch_3fd
        :pswitch_3f6
        :pswitch_3ef
        :pswitch_3e8
        :pswitch_3e1
        :pswitch_3da
        :pswitch_3d3
        :pswitch_3cc
        :pswitch_3c5
        :pswitch_3be
        :pswitch_3b7
        :pswitch_3b0
        :pswitch_3a9
        :pswitch_3a2
        :pswitch_39b
        :pswitch_394
        :pswitch_38d
        :pswitch_386
        :pswitch_37f
        :pswitch_378
        :pswitch_371
        :pswitch_371
        :pswitch_36a
        :pswitch_363
        :pswitch_35c
        :pswitch_355
    .end packed-switch
.end method
