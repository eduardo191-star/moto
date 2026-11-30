.class public final Lcom/android/server/healthconnect/device/DeviceRecordHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final EMPTY_EXTRA_PERMISSION_MAPPING:Landroid/util/ArrayMap;


# instance fields
.field public mUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/device/DeviceRecordHelper;->EMPTY_EXTRA_PERMISSION_MAPPING:Landroid/util/ArrayMap;

    .line 7
    .line 8
    return-void
.end method
