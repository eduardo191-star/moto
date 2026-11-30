.class public final Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public final mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public final mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

.field public final mPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;


# direct methods
.method public constructor <init>(Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;->mPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public mergePriorityLists(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$PriorityList;",
            ">;)V"
        }
    .end annotation

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper$$ExternalSyntheticLambda1;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p0, v0, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;

    .line 7
    .line 8
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 9
    .line 10
    .line 11
    invoke-interface {p1, v0}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method
