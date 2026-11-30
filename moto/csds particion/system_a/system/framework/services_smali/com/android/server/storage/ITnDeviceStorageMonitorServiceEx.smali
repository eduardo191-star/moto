.class public interface abstract Lcom/android/server/storage/ITnDeviceStorageMonitorServiceEx;
.super Ljava/lang/Object;
.source "ITnDeviceStorageMonitorServiceEx.java"


# static fields
.field public static final MOTO_LOW_STORAGE_WARNING_3G:J

.field public static final MOTO_LOW_STORAGE_WARNING_500M:J

.field public static final MOTO_LOW_STORAGE_WARNING_ALWAYS:Ljava/lang/String; = "low_storage_warning_always_status"

.field public static final MOTO_LOW_STORAGE_WARNING_ALWAYS_OFF:I = 0x1

.field public static final MOTO_LOW_STORAGE_WARNING_ALWAYS_ON:I = 0x0

.field public static final MOTO_LOW_STORAGE_WARNING_NEXT_TIME_KEY_3G:Ljava/lang/String; = "low_storage_warning_next_time_3g"

.field public static final MOTO_LOW_STORAGE_WARNING_NEXT_TIME_KEY_500M:Ljava/lang/String; = "low_storage_warning_next_time_500m"

.field public static final MOTO_LOW_STORAGE_WARNING_ONE_DAY:J = 0x5265c00L

.field public static final MOTO_LOW_STORAGE_WARNING_TYPE:Ljava/lang/String; = "low_storage_warning_type"

.field public static final MOTO_LOW_STORAGE_WARNING_TYPE_3G:Ljava/lang/String; = "type_3G"

.field public static final MOTO_LOW_STORAGE_WARNING_TYPE_500M:Ljava/lang/String; = "type_500M"


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 16
    sget-object v0, Landroid/util/DataUnit;->GIGABYTES:Landroid/util/DataUnit;

    const-wide/16 v1, 0x3

    invoke-virtual {v0, v1, v2}, Landroid/util/DataUnit;->toBytes(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/storage/ITnDeviceStorageMonitorServiceEx;->MOTO_LOW_STORAGE_WARNING_3G:J

    .line 17
    sget-object v0, Landroid/util/DataUnit;->MEGABYTES:Landroid/util/DataUnit;

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, v1, v2}, Landroid/util/DataUnit;->toBytes(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/storage/ITnDeviceStorageMonitorServiceEx;->MOTO_LOW_STORAGE_WARNING_500M:J

    return-void
.end method


# virtual methods
.method public abstract checkLowStorage(J)Z
.end method

.method public abstract initContentObserver(Landroid/content/Context;)V
.end method
