.class public interface abstract annotation Lvendor/mediatek/hardware/mbrain/MBrain_Event;
.super Ljava/lang/Object;
.source "MBrain_Event.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# static fields
.field public static final blacklist MB_API_GET_CUSTOMIZE_INFO:B = 0x1dt

.field public static final blacklist MB_APU_GET_INFO:B = 0x3ct

.field public static final blacklist MB_APU_SET_INFO:B = 0x3bt

.field public static final blacklist MB_AUDIO_BUFFER_UNDERFLOW:B = 0x9t

.field public static final blacklist MB_AUDIO_CUSTOMIZE:B = 0xdt

.field public static final blacklist MB_AUDIO_SSE_PROFILE:B = 0x10t

.field public static final blacklist MB_AUDIO_UDM_LOG:B = 0x13t

.field public static final blacklist MB_AUTO_CLIENT:B = 0x4dt

.field public static final blacklist MB_AUTO_CLIENT_AN_OSTRANSLATENCY_EVENT_NOTIFY:B = 0x50t

.field public static final blacklist MB_AUTO_CLIENT_AN_OSTRANSLATENCY_UT_INFO:B = 0x4ft

.field public static final blacklist MB_AUTO_CLIENT_AN_POWER_SUSPEND_CUSTOMIZE:B = 0x52t

.field public static final blacklist MB_AUTO_CLIENT_AN_POWER_SUSPEND_NOTIFY:B = 0x51t

.field public static final blacklist MB_AUTO_CLIENT_AN_UX_SET_INFO:B = 0x4et

.field public static final blacklist MB_AUTO_CLIENT_HV_CUSTOMIZE:B = 0x53t

.field public static final blacklist MB_AUTO_CLIENT_TO_HOST_TRANS_DATA_INFO:B = 0x54t

.field public static final blacklist MB_AUTO_END:B = 0x55t

.field public static final blacklist MB_AUTO_HOST:B = 0x47t

.field public static final blacklist MB_AUTO_HOST_POWER_SUSPEND_CUSTOMIZE:B = 0x4at

.field public static final blacklist MB_AUTO_HOST_POWER_SUSPEND_NOTIFY:B = 0x49t

.field public static final blacklist MB_AUTO_HOST_SYSTEMD_CUSTOMIZE:B = 0x4bt

.field public static final blacklist MB_AUTO_HOST_UX_SET_INFO:B = 0x48t

.field public static final blacklist MB_AUTO_HOST_VOICE_AWAKE_CUSTOMIZE:B = 0x4ct

.field public static final blacklist MB_BT_CUSTOMIZE:B = 0x36t

.field public static final blacklist MB_BT_EVENT_NOTIFY:B = 0x37t

.field public static final blacklist MB_CAMERA_CUSTOMIZE:B = 0x1ft

.field public static final blacklist MB_CAMERA_EVENT_NOTIFY:B = 0x20t

.field public static final blacklist MB_COMMON_CUSTOMIZE:B = 0xbt

.field public static final blacklist MB_COMMON_EVENT_NOTIFY:B = 0x22t

.field public static final blacklist MB_COMMON_PROFILE:B = 0x21t

.field public static final blacklist MB_COMMON_TRACE_NOTIFY:B = 0x1et

.field public static final blacklist MB_CONTROL_MSG:B = 0xat

.field public static final blacklist MB_CPUFREQCAP_NOTIFY:B = 0x1at

.field public static final blacklist MB_DEFAULT:B = 0x0t

.field public static final blacklist MB_DISPLAY_CUSTOMIZE:B = 0x41t

.field public static final blacklist MB_DISPLAY_EVENT_NOTIFY:B = 0x42t

.field public static final blacklist MB_GAME_GET_INFO:B = 0x33t

.field public static final blacklist MB_GAME_SET_INFO:B = 0x32t

.field public static final blacklist MB_GAME_STUTTER:B = 0x8t

.field public static final blacklist MB_GAMING_CUSTOMIZE:B = 0xct

.field public static final blacklist MB_GAMING_PROFILE:B = 0x18t

.field public static final blacklist MB_GNSS_CUSTOMIZE:B = 0x25t

.field public static final blacklist MB_GNSS_EVENT_NOTIFY:B = 0x26t

.field public static final blacklist MB_GPU_GET_INFO:B = 0x2ft

.field public static final blacklist MB_GPU_SET_INFO:B = 0x2et

.field public static final blacklist MB_JAVA_APP_STATE_CHANGE:B = 0x5t

.field public static final blacklist MB_JAVA_APP_SWITCH:B = 0x2t

.field public static final blacklist MB_JAVA_AUDIO_ROUTE_CHANGE:B = 0x16t

.field public static final blacklist MB_JAVA_CHARGE_CHANGE:B = 0x3t

.field public static final blacklist MB_JAVA_CUSTOMIZE:B = 0x29t

.field public static final blacklist MB_JAVA_GET_INFO:B = 0x2ct

.field public static final blacklist MB_JAVA_NETWORK_CHANGE:B = 0x4t

.field public static final blacklist MB_JAVA_RETRIEVER_NOTIFY:B = 0x2at

.field public static final blacklist MB_JAVA_SCREEN_CHANGE:B = 0x7t

.field public static final blacklist MB_JAVA_SET_INFO:B = 0x2bt

.field public static final blacklist MB_JAVA_SHUTDOWN_MSG:B = 0x14t

.field public static final blacklist MB_JAVA_TELEPHONY_EVENT_NOTIFY:B = 0x57t

.field public static final blacklist MB_JAVA_TIMESYS_CHANGE:B = 0x11t

.field public static final blacklist MB_JAVA_USB_CHANGE:B = 0x6t

.field public static final blacklist MB_JAVA_VIDEO_ROUTE_CHANGE:B = 0x15t

.field public static final blacklist MB_LICENSE_VERIFY:B = 0x2dt

.field public static final blacklist MB_MD_CUSTOMIZE:B = 0x27t

.field public static final blacklist MB_MD_GET_INFO:B = 0x63t

.field public static final blacklist MB_MD_NOTIFY:B = 0x28t

.field public static final blacklist MB_MD_SET_INFO:B = 0x62t

.field public static final blacklist MB_MD_UDM_LOG:B = 0x17t

.field public static final blacklist MB_MEMORY_CUSTOMIZE:B = 0x1bt

.field public static final blacklist MB_MEMORY_EVENT_NOTIFY:B = 0x1ct

.field public static final blacklist MB_MMDVFS_CUSTOMIZE:B = 0x43t

.field public static final blacklist MB_MMDVFS_EVENT_NOTIFY:B = 0x44t

.field public static final blacklist MB_PMIC_GET_INFO:B = 0x40t

.field public static final blacklist MB_PMIC_SET_INFO:B = 0x3ft

.field public static final blacklist MB_POWER_CUSTOMIZE:B = 0x5et

.field public static final blacklist MB_POWER_EVENT_NOTIFY:B = 0x5dt

.field public static final blacklist MB_POWER_GET_INFO:B = 0x35t

.field public static final blacklist MB_POWER_SET_INFO:B = 0x34t

.field public static final blacklist MB_POWER_THROTTLE_EVENT_NOTIFY:B = 0x3dt

.field public static final blacklist MB_SCP_CUSTOMIZE:B = 0x61t

.field public static final blacklist MB_SCP_EVENT_NOTIFY:B = 0x60t

.field public static final blacklist MB_SCP_GET_INFO:B = 0x39t

.field public static final blacklist MB_SCP_SET_INFO:B = 0x38t

.field public static final blacklist MB_SPM_EVENT_NOTIFY:B = 0x5ft

.field public static final blacklist MB_SPM_GET_INFO:B = 0x46t

.field public static final blacklist MB_SPM_SET_INFO:B = 0x45t

.field public static final blacklist MB_STORAGE_CUSTOMIZE:B = 0x5at

.field public static final blacklist MB_STORAGE_EVENT_NOTIFY:B = 0x59t

.field public static final blacklist MB_STORAGE_GET_INFO:B = 0x5ct

.field public static final blacklist MB_STORAGE_SET_INFO:B = 0x5bt

.field public static final blacklist MB_SYSTEM_SCAN:B = 0x1t

.field public static final blacklist MB_SYSTEM_SUMMARY:B = 0x19t

.field public static final blacklist MB_TELEPHONY_RILD_EVENT_NOTIFY:B = 0x58t

.field public static final blacklist MB_THERMAL_CHANGE:B = 0x12t

.field public static final blacklist MB_THERMAL_CUSTOMIZE:B = 0xft

.field public static final blacklist MB_THERMAL_THROTTLE_EVENT_NOTIFY:B = 0x3et

.field public static final blacklist MB_TOUCH_CUSTOMIZE:B = 0x68t

.field public static final blacklist MB_TOUCH_EVENT_NOTIFY:B = 0x67t

.field public static final blacklist MB_TRUSTY_CUSTOMIZE:B = 0x66t

.field public static final blacklist MB_TRUSTY_GET_INFO:B = 0x65t

.field public static final blacklist MB_TRUSTY_SET_INFO:B = 0x64t

.field public static final blacklist MB_USB_HOST_EVENT_NOTIFY:B = 0x56t

.field public static final blacklist MB_UX_GET_INFO:B = 0x31t

.field public static final blacklist MB_UX_SET_INFO:B = 0x30t

.field public static final blacklist MB_VIDEOCODEC_EVENT_NOTIFY:B = 0x3at

.field public static final blacklist MB_VIDEO_CUSTOMIZE:B = 0xet

.field public static final blacklist MB_WIFI_CUSTOMIZE:B = 0x23t

.field public static final blacklist MB_WIFI_EVENT_NOTIFY:B = 0x24t
