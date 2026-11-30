.class public abstract Lcom/android/permission/jarjar/com/android/permissioncontroller/PermissionControllerStatsLog;
.super Ljava/lang/Object;
.source "PermissionControllerStatsLog.java"


# static fields
.field public static final ANNOTATION_ID_DEFAULT_STATE:B

.field public static final ANNOTATION_ID_EXCLUSIVE_STATE:B

.field public static final ANNOTATION_ID_IS_UID:B

.field public static final ANNOTATION_ID_PRIMARY_FIELD:B

.field public static final ANNOTATION_ID_PRIMARY_FIELD_FIRST_UID:B

.field public static final ANNOTATION_ID_STATE_NESTED:B

.field public static final ANNOTATION_ID_TRIGGER_STATE_RESET:B

.field public static final ANNOTATION_ID_TRUNCATE_TIMESTAMP:B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x1

    .line 585
    sput-byte v0, Lcom/android/permission/jarjar/com/android/permissioncontroller/PermissionControllerStatsLog;->ANNOTATION_ID_IS_UID:B

    const/4 v0, 0x2

    .line 590
    sput-byte v0, Lcom/android/permission/jarjar/com/android/permissioncontroller/PermissionControllerStatsLog;->ANNOTATION_ID_TRUNCATE_TIMESTAMP:B

    const/4 v0, 0x3

    .line 595
    sput-byte v0, Lcom/android/permission/jarjar/com/android/permissioncontroller/PermissionControllerStatsLog;->ANNOTATION_ID_PRIMARY_FIELD:B

    const/4 v0, 0x4

    .line 600
    sput-byte v0, Lcom/android/permission/jarjar/com/android/permissioncontroller/PermissionControllerStatsLog;->ANNOTATION_ID_EXCLUSIVE_STATE:B

    const/4 v0, 0x5

    .line 605
    sput-byte v0, Lcom/android/permission/jarjar/com/android/permissioncontroller/PermissionControllerStatsLog;->ANNOTATION_ID_PRIMARY_FIELD_FIRST_UID:B

    const/4 v0, 0x6

    .line 610
    sput-byte v0, Lcom/android/permission/jarjar/com/android/permissioncontroller/PermissionControllerStatsLog;->ANNOTATION_ID_DEFAULT_STATE:B

    const/4 v0, 0x7

    .line 615
    sput-byte v0, Lcom/android/permission/jarjar/com/android/permissioncontroller/PermissionControllerStatsLog;->ANNOTATION_ID_TRIGGER_STATE_RESET:B

    const/16 v0, 0x8

    .line 620
    sput-byte v0, Lcom/android/permission/jarjar/com/android/permissioncontroller/PermissionControllerStatsLog;->ANNOTATION_ID_STATE_NESTED:B

    return-void
.end method

.method public static write(II)V
    .registers 5

    .line 635
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 636
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 637
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    const/16 p1, 0xb4

    const/4 v1, 0x1

    if-ne p1, p0, :cond_1a

    .line 639
    sget-byte p1, Lcom/android/permission/jarjar/com/android/permissioncontroller/PermissionControllerStatsLog;->ANNOTATION_ID_EXCLUSIVE_STATE:B

    invoke-virtual {v0, p1, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 640
    sget-byte p1, Lcom/android/permission/jarjar/com/android/permissioncontroller/PermissionControllerStatsLog;->ANNOTATION_ID_STATE_NESTED:B

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    :cond_1a
    const/16 p1, 0x33c

    if-ne p1, p0, :cond_23

    .line 643
    sget-byte p0, Lcom/android/permission/jarjar/com/android/permissioncontroller/PermissionControllerStatsLog;->ANNOTATION_ID_IS_UID:B

    invoke-virtual {v0, p0, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 646
    :cond_23
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 647
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object p0

    invoke-static {p0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    return-void
.end method

.method public static write(IILjava/lang/String;ZZZZZ)V
    .registers 9

    .line 695
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 696
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 697
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    const/16 p1, 0x40a

    if-ne p1, p0, :cond_14

    .line 699
    sget-byte p0, Lcom/android/permission/jarjar/com/android/permissioncontroller/PermissionControllerStatsLog;->ANNOTATION_ID_IS_UID:B

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 701
    :cond_14
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 702
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 703
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 704
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 705
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 706
    invoke-virtual {v0, p7}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 708
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 709
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object p0

    invoke-static {p0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    return-void
.end method

.method public static write(IZI)V
    .registers 4

    .line 625
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 626
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 627
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 628
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 630
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 631
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object p0

    invoke-static {p0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    return-void
.end method
