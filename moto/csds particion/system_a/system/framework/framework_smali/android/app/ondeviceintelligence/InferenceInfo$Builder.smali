.class public Landroid/app/ondeviceintelligence/InferenceInfo$Builder;
.super Ljava/lang/Object;
.source "InferenceInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/ondeviceintelligence/InferenceInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private blacklist endTimeMs:J

.field private blacklist startTimeMs:J

.field private blacklist suspendedTimeMs:J

.field private blacklist uid:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/app/ondeviceintelligence/InferenceInfo;
    .registers 10

    .line 207
    new-instance v8, Landroid/app/ondeviceintelligence/InferenceInfo;

    iget v1, p0, Landroid/app/ondeviceintelligence/InferenceInfo$Builder;->uid:I

    iget-wide v2, p0, Landroid/app/ondeviceintelligence/InferenceInfo$Builder;->startTimeMs:J

    iget-wide v4, p0, Landroid/app/ondeviceintelligence/InferenceInfo$Builder;->endTimeMs:J

    iget-wide v6, p0, Landroid/app/ondeviceintelligence/InferenceInfo$Builder;->suspendedTimeMs:J

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Landroid/app/ondeviceintelligence/InferenceInfo;-><init>(IJJJ)V

    return-object v8
.end method

.method public blacklist setEndTimeMs(J)Landroid/app/ondeviceintelligence/InferenceInfo$Builder;
    .registers 3
    .param p1, "endTimeMs"    # J

    .line 186
    iput-wide p1, p0, Landroid/app/ondeviceintelligence/InferenceInfo$Builder;->endTimeMs:J

    .line 187
    return-object p0
.end method

.method public blacklist setStartTimeMs(J)Landroid/app/ondeviceintelligence/InferenceInfo$Builder;
    .registers 3
    .param p1, "startTimeMs"    # J

    .line 175
    iput-wide p1, p0, Landroid/app/ondeviceintelligence/InferenceInfo$Builder;->startTimeMs:J

    .line 176
    return-object p0
.end method

.method public blacklist setSuspendedTimeMs(J)Landroid/app/ondeviceintelligence/InferenceInfo$Builder;
    .registers 3
    .param p1, "suspendedTimeMs"    # J

    .line 197
    iput-wide p1, p0, Landroid/app/ondeviceintelligence/InferenceInfo$Builder;->suspendedTimeMs:J

    .line 198
    return-object p0
.end method

.method public blacklist setUid(I)Landroid/app/ondeviceintelligence/InferenceInfo$Builder;
    .registers 2
    .param p1, "uid"    # I

    .line 164
    iput p1, p0, Landroid/app/ondeviceintelligence/InferenceInfo$Builder;->uid:I

    .line 165
    return-object p0
.end method
