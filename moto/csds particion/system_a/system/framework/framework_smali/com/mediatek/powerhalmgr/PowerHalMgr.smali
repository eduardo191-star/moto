.class public Lcom/mediatek/powerhalmgr/PowerHalMgr;
.super Ljava/lang/Object;
.source "PowerHalMgr.java"


# static fields
.field public static final blacklist DFPS_MODE_ARR:I = 0x2

.field public static final blacklist DFPS_MODE_DEFAULT:I = 0x0

.field public static final blacklist DFPS_MODE_FRR:I = 0x1

.field public static final blacklist DFPS_MODE_INTERNAL_SW:I = 0x3

.field public static final blacklist DFPS_MODE_MAXIMUM:I = 0x4

.field public static final blacklist MTKPOWER_DISP_MODE_DEFAULT:I = 0x0

.field public static final blacklist MTKPOWER_DISP_MODE_EN:I = 0x1

.field public static final blacklist MTKPOWER_DISP_MODE_NUM:I = 0x2

.field public static final blacklist MTKPOWER_HINT_ALWAYS_ENABLE:I = 0xfffffff

.field public static final blacklist MTKPOWER_SCREEN_OFF_DISABLE:I = 0x0

.field public static final blacklist MTKPOWER_SCREEN_OFF_ENABLE:I = 0x1

.field public static final blacklist MTKPOWER_SCREEN_OFF_WAIT_RESTORE:I = 0x2

.field public static final blacklist MTKPOWER_STATE_DEAD:I = 0x3

.field public static final blacklist MTKPOWER_STATE_DESTORYED:I = 0x2

.field public static final blacklist MTKPOWER_STATE_PAUSED:I = 0x0

.field public static final blacklist MTKPOWER_STATE_RESUMED:I = 0x1

.field public static final blacklist MTKPOWER_STATE_STOPPED:I = 0x4

.field public static final blacklist PERF_RES_AI_APUSYS_BOOST_IPU_IF:I = 0x1810000

.field public static final blacklist PERF_RES_AI_MDLA_FREQ_MAX:I = 0x180c000

.field public static final blacklist PERF_RES_AI_MDLA_FREQ_MIN:I = 0x1808000

.field public static final blacklist PERF_RES_AI_VPU_FREQ_MAX_CORE_0:I = 0x1804000

.field public static final blacklist PERF_RES_AI_VPU_FREQ_MAX_CORE_1:I = 0x1804100

.field public static final blacklist PERF_RES_AI_VPU_FREQ_MIN_CORE_0:I = 0x1800000

.field public static final blacklist PERF_RES_AI_VPU_FREQ_MIN_CORE_1:I = 0x1800100

.field public static final blacklist PERF_RES_CFP_DOWN_LOADING:I = 0x3008300

.field public static final blacklist PERF_RES_CFP_DOWN_OPP:I = 0x3008700

.field public static final blacklist PERF_RES_CFP_DOWN_TIME:I = 0x3008500

.field public static final blacklist PERF_RES_CFP_ENABLE:I = 0x3008000

.field public static final blacklist PERF_RES_CFP_POLLING_MS:I = 0x3008100

.field public static final blacklist PERF_RES_CFP_UP_LOADING:I = 0x3008200

.field public static final blacklist PERF_RES_CFP_UP_OPP:I = 0x3008600

.field public static final blacklist PERF_RES_CFP_UP_TIME:I = 0x3008400

.field public static final blacklist PERF_RES_CPUCORE_MAX_CLUSTER_0:I = 0x804000

.field public static final blacklist PERF_RES_CPUCORE_MAX_CLUSTER_1:I = 0x804100

.field public static final blacklist PERF_RES_CPUCORE_MIN_CLUSTER_0:I = 0x800000

.field public static final blacklist PERF_RES_CPUCORE_MIN_CLUSTER_1:I = 0x800100

.field public static final blacklist PERF_RES_CPUFREQ_CCI_FREQ:I = 0x410000

.field public static final blacklist PERF_RES_CPUFREQ_MAX_CLUSTER_0:I = 0x404000

.field public static final blacklist PERF_RES_CPUFREQ_MAX_CLUSTER_1:I = 0x404100

.field public static final blacklist PERF_RES_CPUFREQ_MAX_HL_CLUSTER_0:I = 0x40c000

.field public static final blacklist PERF_RES_CPUFREQ_MAX_HL_CLUSTER_1:I = 0x40c100

.field public static final blacklist PERF_RES_CPUFREQ_MIN_CLUSTER_0:I = 0x400000

.field public static final blacklist PERF_RES_CPUFREQ_MIN_CLUSTER_1:I = 0x400100

.field public static final blacklist PERF_RES_CPUFREQ_MIN_HL_CLUSTER_0:I = 0x408000

.field public static final blacklist PERF_RES_CPUFREQ_MIN_HL_CLUSTER_1:I = 0x408100

.field public static final blacklist PERF_RES_CPUFREQ_PERF_MODE:I = 0x414000

.field public static final blacklist PERF_RES_CUSTOM_RESOURCE_1:I = 0x10000000

.field public static final blacklist PERF_RES_DISP_DECOUPLE:I = 0x2408000

.field public static final blacklist PERF_RES_DISP_DFPS_FPS:I = 0x2400100

.field public static final blacklist PERF_RES_DISP_DFPS_MODE:I = 0x2400000

.field public static final blacklist PERF_RES_DISP_IDLE_TIME:I = 0x240c000

.field public static final blacklist PERF_RES_DISP_VIDEO_MODE:I = 0x2404000

.field public static final blacklist PERF_RES_DRAM_CM_MGR:I = 0x1010000

.field public static final blacklist PERF_RES_DRAM_CM_MGR_CAM_ENABLE:I = 0x1010100

.field public static final blacklist PERF_RES_DRAM_CM_RATIO_UP_X_0:I = 0x1014000

.field public static final blacklist PERF_RES_DRAM_CM_RATIO_UP_X_1:I = 0x1014100

.field public static final blacklist PERF_RES_DRAM_CM_RATIO_UP_X_2:I = 0x1014200

.field public static final blacklist PERF_RES_DRAM_CM_RATIO_UP_X_3:I = 0x1014300

.field public static final blacklist PERF_RES_DRAM_CM_RATIO_UP_X_4:I = 0x1014400

.field public static final blacklist PERF_RES_DRAM_OPP_MIN:I = 0x1000000

.field public static final blacklist PERF_RES_DRAM_VCORE_BW_ENABLE:I = 0x1008000

.field public static final blacklist PERF_RES_DRAM_VCORE_BW_THRES:I = 0x1008100

.field public static final blacklist PERF_RES_DRAM_VCORE_BW_THRESH_LP3:I = 0x1008200

.field public static final blacklist PERF_RES_DRAM_VCORE_MIN:I = 0x1004000

.field public static final blacklist PERF_RES_DRAM_VCORE_MIN_LP3:I = 0x1004100

.field public static final blacklist PERF_RES_DRAM_VCORE_POLICY:I = 0x100c000

.field public static final blacklist PERF_RES_FPS_EARA_BENCH:I = 0x2028000

.field public static final blacklist PERF_RES_FPS_EARA_THERMAL_ENABLE:I = 0x2038000

.field public static final blacklist PERF_RES_FPS_FBT_BHR:I = 0x2024000

.field public static final blacklist PERF_RES_FPS_FBT_BHR_OPP:I = 0x2020000

.field public static final blacklist PERF_RES_FPS_FBT_BOOST_TA:I = 0x2030000

.field public static final blacklist PERF_RES_FPS_FBT_DEQTIME_BOUND:I = 0x2010000

.field public static final blacklist PERF_RES_FPS_FBT_FLOOR_BOUND:I = 0x2014000

.field public static final blacklist PERF_RES_FPS_FBT_KMIN:I = 0x2018000

.field public static final blacklist PERF_RES_FPS_FBT_MIN_RESCUE_PERCENT:I = 0x200c100

.field public static final blacklist PERF_RES_FPS_FBT_RESCUE_C:I = 0x203c300

.field public static final blacklist PERF_RES_FPS_FBT_RESCUE_F:I = 0x203c000

.field public static final blacklist PERF_RES_FPS_FBT_RESCUE_PERCENT:I = 0x203c100

.field public static final blacklist PERF_RES_FPS_FBT_SHORT_RESCUE_NS:I = 0x200c000

.field public static final blacklist PERF_RES_FPS_FBT_ULTRA_RESCUE:I = 0x203c200

.field public static final blacklist PERF_RES_FPS_FPSGO_ADJ_CNT:I = 0x2040100

.field public static final blacklist PERF_RES_FPS_FPSGO_ADJ_DEBNC_CNT:I = 0x2040200

.field public static final blacklist PERF_RES_FPS_FPSGO_ADJ_LOADING:I = 0x2040000

.field public static final blacklist PERF_RES_FPS_FPSGO_ADJ_LOADING_TIMEDIFF:I = 0x2040300

.field public static final blacklist PERF_RES_FPS_FPSGO_DEP_FRAMES:I = 0x2048000

.field public static final blacklist PERF_RES_FPS_FPSGO_ENABLE:I = 0x2004000

.field public static final blacklist PERF_RES_FPS_FPSGO_GPU_BLOCK_BOOST:I = 0x202c000

.field public static final blacklist PERF_RES_FPS_FPSGO_IDLEPREFER:I = 0x2050000

.field public static final blacklist PERF_RES_FPS_FPSGO_LLF_POLICY:I = 0x2044100

.field public static final blacklist PERF_RES_FPS_FPSGO_LLF_TH:I = 0x2044000

.field public static final blacklist PERF_RES_FPS_FPSGO_MARGIN_MODE:I = 0x2034000

.field public static final blacklist PERF_RES_FPS_FPSGO_MARGIN_MODE_DBNC_A:I = 0x2034100

.field public static final blacklist PERF_RES_FPS_FPSGO_MARGIN_MODE_DBNC_B:I = 0x2034200

.field public static final blacklist PERF_RES_FPS_FPSGO_SP_CK_PERIOD:I = 0x2048300

.field public static final blacklist PERF_RES_FPS_FPSGO_SP_NAME_ID:I = 0x2048100

.field public static final blacklist PERF_RES_FPS_FPSGO_SP_SUB:I = 0x2048200

.field public static final blacklist PERF_RES_FPS_FSTB_FORCE_VAG:I = 0x2008000

.field public static final blacklist PERF_RES_FPS_FSTB_FPS_LOWER:I = 0x2000000

.field public static final blacklist PERF_RES_FPS_FSTB_FPS_UPPER:I = 0x2000100

.field public static final blacklist PERF_RES_FPS_FSTB_SOFT_FPS_LOWER:I = 0x201c000

.field public static final blacklist PERF_RES_FPS_FSTB_SOFT_FPS_UPPER:I = 0x201c100

.field public static final blacklist PERF_RES_FPS_GBE1_ENABLE:I = 0x204c000

.field public static final blacklist PERF_RES_FPS_GBE2_ENABLE:I = 0x204c100

.field public static final blacklist PERF_RES_FPS_GBE2_LOADING_TH:I = 0x204c300

.field public static final blacklist PERF_RES_FPS_GBE2_MAX_BOOST_CNT:I = 0x204c400

.field public static final blacklist PERF_RES_FPS_GBE2_TIMER2_MS:I = 0x204c200

.field public static final blacklist PERF_RES_FPS_GBE_POLICY_MASK:I = 0x204c500

.field public static final blacklist PERF_RES_GPU_FREQ_LOW_LATENCY:I = 0xc08000

.field public static final blacklist PERF_RES_GPU_FREQ_MAX:I = 0xc04000

.field public static final blacklist PERF_RES_GPU_FREQ_MIN:I = 0xc00000

.field public static final blacklist PERF_RES_GPU_GED_CWAITG:I = 0xc0c400

.field public static final blacklist PERF_RES_GPU_GED_DVFS_LOADING_MODE:I = 0xc0c600

.field public static final blacklist PERF_RES_GPU_GED_GX_BOOST:I = 0xc0c500

.field public static final blacklist PERF_RES_GPU_GED_LOADING_BASE_DVFS_STEP:I = 0xc0c300

.field public static final blacklist PERF_RES_GPU_GED_MARGIN_MODE:I = 0xc0c100

.field public static final blacklist PERF_RES_GPU_GED_TIMER_BASE_DVFS_MARGIN:I = 0xc0c200

.field public static final blacklist PERF_RES_GPU_GED_UNUSED_1:I = 0xc0c000

.field public static final blacklist PERF_RES_GPU_POWER_POLICY:I = 0xc10000

.field public static final blacklist PERF_RES_IO_BLKDEV_READAHEAD:I = 0x2c0c000

.field public static final blacklist PERF_RES_IO_BOOST_VALUE:I = 0x2c00000

.field public static final blacklist PERF_RES_IO_DATA_FS_BOOST:I = 0x2c14000

.field public static final blacklist PERF_RES_IO_EXT4_DATA_BOOST:I = 0x2c10000

.field public static final blacklist PERF_RES_IO_F2FS_EMMC_BOOST:I = 0x2c08000

.field public static final blacklist PERF_RES_IO_F2FS_UFS_BOOST:I = 0x2c04000

.field public static final blacklist PERF_RES_IO_F2FS_UFS_BOOST_ULTRA:I = 0x2c04100

.field public static final blacklist PERF_RES_IO_UCLAMP_MIN:I = 0x2c00100

.field public static final blacklist PERF_RES_NET_BT_A2DP_LOW_LATENCY:I = 0x2810000

.field public static final blacklist PERF_RES_NET_MD_CERT_PID:I = 0x280c200

.field public static final blacklist PERF_RES_NET_MD_CRASH_PID:I = 0x280c300

.field public static final blacklist PERF_RES_NET_MD_GAME_MODE:I = 0x280c100

.field public static final blacklist PERF_RES_NET_MD_LOW_LATENCY:I = 0x280c000

.field public static final blacklist PERF_RES_NET_MD_WEAK_SIG_OPT:I = 0x280c400

.field public static final blacklist PERF_RES_NET_NETD_BLOCK_UID:I = 0x2808100

.field public static final blacklist PERF_RES_NET_NETD_BOOST_UID:I = 0x2808000

.field public static final blacklist PERF_RES_NET_WIFI_CAM:I = 0x2800000

.field public static final blacklist PERF_RES_NET_WIFI_LOW_LATENCY:I = 0x2804000

.field public static final blacklist PERF_RES_NET_WIFI_SMART_PREDICT:I = 0x2804100

.field public static final blacklist PERF_RES_PERF_TASK_TURBO:I = 0x300c000

.field public static final blacklist PERF_RES_POWERHAL_SCN_CRASH:I = 0x3400100

.field public static final blacklist PERF_RES_POWERHAL_SCREEN_OFF_STATE:I = 0x3400000

.field public static final blacklist PERF_RES_POWERHAL_SPORTS_MODE:I = 0x3404000

.field public static final blacklist PERF_RES_POWERHAL_SPORTS_MODE_APP_SMART_MODE:I = 0x3404100

.field public static final blacklist PERF_RES_POWERHAL_TOUCH_BOOST_ACTIVE_TIME:I = 0x3408200

.field public static final blacklist PERF_RES_POWERHAL_TOUCH_BOOST_DURATION:I = 0x3408100

.field public static final blacklist PERF_RES_POWERHAL_TOUCH_BOOST_EAS_BOOST:I = 0x3408300

.field public static final blacklist PERF_RES_POWERHAL_TOUCH_BOOST_ENABLE:I = 0x3408500

.field public static final blacklist PERF_RES_POWERHAL_TOUCH_BOOST_NOTIFY_FBC:I = 0x3408600

.field public static final blacklist PERF_RES_POWERHAL_TOUCH_BOOST_OPP:I = 0x3408000

.field public static final blacklist PERF_RES_POWERHAL_TOUCH_BOOST_TIME_TO_LAST_TOUCH:I = 0x3408400

.field public static final blacklist PERF_RES_POWERHAL_WHITELIST_ACT_SWITCH_TIME:I = 0x340c200

.field public static final blacklist PERF_RES_POWERHAL_WHITELIST_APP_LAUNCH_TIME_COLD:I = 0x340c000

.field public static final blacklist PERF_RES_POWERHAL_WHITELIST_APP_LAUNCH_TIME_WARM:I = 0x340c100

.field public static final blacklist PERF_RES_POWER_CPUFREQ_ABOVE_HISPEED_DELAY:I = 0x1c08000

.field public static final blacklist PERF_RES_POWER_CPUFREQ_HISPEED_FREQ:I = 0x1c00000

.field public static final blacklist PERF_RES_POWER_CPUFREQ_MIN_SAMPLE_TIME:I = 0x1c04000

.field public static final blacklist PERF_RES_POWER_CPUFREQ_POWER_MODE:I = 0x1c0c000

.field public static final blacklist PERF_RES_POWER_CPUIDLE_MCDI_ENABLE:I = 0x1c3c000

.field public static final blacklist PERF_RES_POWER_HINT_EXT_HINT:I = 0x3410100

.field public static final blacklist PERF_RES_POWER_HINT_EXT_HINT_FOR_GAME:I = 0x3410500

.field public static final blacklist PERF_RES_POWER_HINT_EXT_HINT_HOLD_TIME:I = 0x3410200

.field public static final blacklist PERF_RES_POWER_HINT_HOLD_TIME:I = 0x3410000

.field public static final blacklist PERF_RES_POWER_HPS_HEAVY_TASK:I = 0x1c1c000

.field public static final blacklist PERF_RES_POWER_HPS_POWER_MODE:I = 0x1c20000

.field public static final blacklist PERF_RES_POWER_HPS_RUSH_BOOST_ENABLE:I = 0x1c18000

.field public static final blacklist PERF_RES_POWER_HPS_RUSH_BOOST_THRESH:I = 0x1c18100

.field public static final blacklist PERF_RES_POWER_HPS_THRESH_DOWN:I = 0x1c10100

.field public static final blacklist PERF_RES_POWER_HPS_THRESH_UP:I = 0x1c10000

.field public static final blacklist PERF_RES_POWER_HPS_TIMES_DOWN:I = 0x1c14100

.field public static final blacklist PERF_RES_POWER_HPS_TIMES_UP:I = 0x1c14000

.field public static final blacklist PERF_RES_POWER_PPM_HICA_VAR:I = 0x1c2c000

.field public static final blacklist PERF_RES_POWER_PPM_LIMIT_BIG:I = 0x1c30000

.field public static final blacklist PERF_RES_POWER_PPM_MODE:I = 0x1c28000

.field public static final blacklist PERF_RES_POWER_PPM_ROOT_CLUSTER:I = 0x1c24000

.field public static final blacklist PERF_RES_POWER_PPM_SPORTS_MODE:I = 0x1c34000

.field public static final blacklist PERF_RES_POWER_PPM_USERLIMIT_BOOST:I = 0x1c38000

.field public static final blacklist PERF_RES_POWER_SYSLIMITER_120:I = 0x1c40200

.field public static final blacklist PERF_RES_POWER_SYSLIMITER_60:I = 0x1c40000

.field public static final blacklist PERF_RES_POWER_SYSLIMITER_90:I = 0x1c40100

.field public static final blacklist PERF_RES_POWER_SYSLIMITER_DISABLE:I = 0x1c44000

.field public static final blacklist PERF_RES_SCHED_BOOST:I = 0x1410000

.field public static final blacklist PERF_RES_SCHED_BOOST_VALUE_BG:I = 0x1400200

.field public static final blacklist PERF_RES_SCHED_BOOST_VALUE_FG:I = 0x1400100

.field public static final blacklist PERF_RES_SCHED_BOOST_VALUE_ROOT:I = 0x1400000

.field public static final blacklist PERF_RES_SCHED_BOOST_VALUE_RT:I = 0x1400400

.field public static final blacklist PERF_RES_SCHED_BOOST_VALUE_TA:I = 0x1400300

.field public static final blacklist PERF_RES_SCHED_BTASK_ROTATE:I = 0x141c000

.field public static final blacklist PERF_RES_SCHED_CACHE_AUDIT:I = 0x1420000

.field public static final blacklist PERF_RES_SCHED_CPU_PREFER_TASK_1_BIG:I = 0x1418000

.field public static final blacklist PERF_RES_SCHED_CPU_PREFER_TASK_1_LITTLE:I = 0x1418100

.field public static final blacklist PERF_RES_SCHED_CPU_PREFER_TASK_1_RESERVED:I = 0x1418200

.field public static final blacklist PERF_RES_SCHED_CPU_PREFER_TASK_2_BIG:I = 0x1418300

.field public static final blacklist PERF_RES_SCHED_CPU_PREFER_TASK_2_LITTLE:I = 0x1418400

.field public static final blacklist PERF_RES_SCHED_CPU_PREFER_TASK_2_RESERVED:I = 0x1418500

.field public static final blacklist PERF_RES_SCHED_HEAVY_TASK_AVG_HTASK_AC:I = 0x142c100

.field public static final blacklist PERF_RES_SCHED_HEAVY_TASK_AVG_HTASK_THRES:I = 0x142c200

.field public static final blacklist PERF_RES_SCHED_HEAVY_TASK_THRES:I = 0x142c000

.field public static final blacklist PERF_RES_SCHED_MIGRATE_COST:I = 0x1414000

.field public static final blacklist PERF_RES_SCHED_MTK_PREFER_IDLE:I = 0x1428000

.field public static final blacklist PERF_RES_SCHED_PLUS_DOWN_THROTTLE_NS:I = 0x1424000

.field public static final blacklist PERF_RES_SCHED_PLUS_SYNC_FLAG:I = 0x1424200

.field public static final blacklist PERF_RES_SCHED_PLUS_UP_THROTTLE_NS:I = 0x1424100

.field public static final blacklist PERF_RES_SCHED_PREFER_CPU_BG:I = 0x1434200

.field public static final blacklist PERF_RES_SCHED_PREFER_CPU_FG:I = 0x1434100

.field public static final blacklist PERF_RES_SCHED_PREFER_CPU_ROOT:I = 0x1434000

.field public static final blacklist PERF_RES_SCHED_PREFER_CPU_RT:I = 0x1434400

.field public static final blacklist PERF_RES_SCHED_PREFER_CPU_TA:I = 0x1434300

.field public static final blacklist PERF_RES_SCHED_PREFER_IDLE_BG:I = 0x1404200

.field public static final blacklist PERF_RES_SCHED_PREFER_IDLE_FG:I = 0x1404100

.field public static final blacklist PERF_RES_SCHED_PREFER_IDLE_ROOT:I = 0x1404000

.field public static final blacklist PERF_RES_SCHED_PREFER_IDLE_RT:I = 0x1404400

.field public static final blacklist PERF_RES_SCHED_PREFER_IDLE_TA:I = 0x1404300

.field public static final blacklist PERF_RES_SCHED_TUNE_THRES:I = 0x140c000

.field public static final blacklist PERF_RES_SCHED_UCLAMP_MIN_BG:I = 0x1408200

.field public static final blacklist PERF_RES_SCHED_UCLAMP_MIN_FG:I = 0x1408100

.field public static final blacklist PERF_RES_SCHED_UCLAMP_MIN_ROOT:I = 0x1408000

.field public static final blacklist PERF_RES_SCHED_UCLAMP_MIN_RT:I = 0x1408400

.field public static final blacklist PERF_RES_SCHED_UCLAMP_MIN_TA:I = 0x1408300

.field public static final blacklist PERF_RES_SCHED_WALT:I = 0x1430000

.field public static final blacklist PERF_RES_THERMAL_POLICY:I = 0x3000000

.field public static final blacklist PERF_RES_TOUCH_CHANGE_RATE:I = 0x3010000

.field public static final blacklist PERF_RES_UX_PREDICT_GAME_MODE:I = 0x3004100

.field public static final blacklist PERF_RES_UX_PREDICT_LOW_LATENCY:I = 0x3004000


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist mtkPowerHint(II)V
    .registers 3
    .param p1, "hint"    # I
    .param p2, "data"    # I

    .line 303
    return-void
.end method

.method public blacklist perfCusLockHint(II)I
    .registers 4
    .param p1, "hint"    # I
    .param p2, "duration"    # I

    .line 304
    const/4 v0, -0x1

    return v0
.end method

.method public blacklist perfLockAcquire(II[I)I
    .registers 5
    .param p1, "handle"    # I
    .param p2, "duration"    # I
    .param p3, "list"    # [I

    .line 301
    const/4 v0, -0x1

    return v0
.end method

.method public blacklist perfLockRelease(I)V
    .registers 2
    .param p1, "handle"    # I

    .line 302
    return-void
.end method

.method public blacklist scnConfig(IIIIII)V
    .registers 7
    .param p1, "handle"    # I
    .param p2, "cmd"    # I
    .param p3, "param_1"    # I
    .param p4, "param_2"    # I
    .param p5, "param_3"    # I
    .param p6, "param_4"    # I

    .line 297
    return-void
.end method

.method public blacklist scnDisable(I)V
    .registers 2
    .param p1, "handle"    # I

    .line 300
    return-void
.end method

.method public blacklist scnEnable(II)V
    .registers 3
    .param p1, "handle"    # I
    .param p2, "timeout"    # I

    .line 299
    return-void
.end method

.method public blacklist scnReg()I
    .registers 2

    .line 295
    const/4 v0, -0x1

    return v0
.end method

.method public blacklist scnUnreg(I)V
    .registers 2
    .param p1, "handle"    # I

    .line 298
    return-void
.end method
