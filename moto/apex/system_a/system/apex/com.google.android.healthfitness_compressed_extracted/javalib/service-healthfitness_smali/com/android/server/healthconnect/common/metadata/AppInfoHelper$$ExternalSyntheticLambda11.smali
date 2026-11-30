.class public final synthetic Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda11;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda11;->$r8$classId:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda11;->f$0:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_3c

    .line 6
    .line 7
    .line 8
    check-cast p0, Ljava/util/HashMap;

    .line 9
    .line 10
    check-cast p1, Ljava/lang/Integer;

    .line 11
    .line 12
    check-cast p2, Ljava/util/Set;

    .line 13
    .line 14
    new-instance v0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda13;

    .line 15
    .line 16
    const/4 v1, 0x1

    .line 17
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda13;-><init>(I)V

    .line 18
    .line 19
    .line 20
    iput-object p0, v0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda13;->f$0:Ljava/lang/Object;

    .line 21
    .line 22
    iput-object p1, v0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda13;->f$1:Ljava/lang/Object;

    .line 23
    .line 24
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 25
    .line 26
    .line 27
    invoke-interface {p2, v0}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :pswitch_1e
    check-cast p0, Ljava/util/Map;

    .line 32
    .line 33
    check-cast p1, Ljava/lang/String;

    .line 34
    .line 35
    check-cast p2, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 36
    .line 37
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getRecordTypesUsed()Ljava/util/Set;

    .line 38
    .line 39
    .line 40
    move-result-object p2

    .line 41
    if-eqz p2, :cond_3a

    .line 42
    .line 43
    new-instance v0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda13;

    .line 44
    .line 45
    const/4 v1, 0x0

    .line 46
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda13;-><init>(I)V

    .line 47
    .line 48
    .line 49
    iput-object p0, v0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda13;->f$0:Ljava/lang/Object;

    .line 50
    .line 51
    iput-object p1, v0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda13;->f$1:Ljava/lang/Object;

    .line 52
    .line 53
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 54
    .line 55
    .line 56
    invoke-interface {p2, v0}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    .line 57
    .line 58
    .line 59
    :cond_3a
    return-void

    .line 60
    nop

    .line 61
    :pswitch_data_3c
    .packed-switch 0x0
        :pswitch_1e
    .end packed-switch
.end method
