.class public final Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final EMPTY_PAGE_TOKEN:Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;


# instance fields
.field public mLastRowId:J

.field public mRequest:Landroid/health/connect/ReadMedicalResourcesInitialRequest;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const-wide/16 v1, -0x1

    .line 7
    .line 8
    iput-wide v1, v0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mLastRowId:J

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    iput-object v1, v0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mRequest:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 12
    .line 13
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 14
    .line 15
    .line 16
    sput-object v0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->EMPTY_PAGE_TOKEN:Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

    .line 17
    .line 18
    return-void
.end method

.method public constructor <init>(Landroid/health/connect/ReadMedicalResourcesInitialRequest;J)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mRequest:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 5
    .line 6
    iput-wide p2, p0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mLastRowId:J

    .line 7
    .line 8
    return-void
.end method

.method public static from(Ljava/lang/String;)Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;
    .registers 7

    .line 1
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Ljava/lang/String;

    .line 6
    .line 7
    invoke-virtual {v0, p0}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-direct {v1, p0}, Ljava/lang/String;-><init>([B)V

    .line 12
    .line 13
    .line 14
    const-string p0, ","

    .line 15
    .line 16
    const/4 v0, -0x1

    .line 17
    invoke-virtual {v1, p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    array-length v0, p0

    .line 22
    const-wide/16 v2, 0x0

    .line 23
    .line 24
    const-string v4, "Invalid pageToken"

    .line 25
    .line 26
    const/4 v5, 0x1

    .line 27
    if-ne v0, v5, :cond_34

    .line 28
    .line 29
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 30
    .line 31
    .line 32
    move-result-wide v0

    .line 33
    cmp-long p0, v0, v2

    .line 34
    .line 35
    if-ltz p0, :cond_2f

    .line 36
    .line 37
    new-instance p0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

    .line 38
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    .line 41
    .line 42
    const/4 v2, 0x0

    .line 43
    iput-object v2, p0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mRequest:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 44
    .line 45
    iput-wide v0, p0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mLastRowId:J

    .line 46
    .line 47
    return-object p0

    .line 48
    :cond_2f
    invoke-static {v4}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    const/4 p0, 0x0

    .line 52
    return-object p0

    .line 53
    :cond_34
    array-length v0, p0

    .line 54
    const/4 v1, 0x3

    .line 55
    if-ne v0, v1, :cond_98

    .line 56
    .line 57
    const/4 v0, 0x0

    .line 58
    aget-object v0, p0, v0

    .line 59
    .line 60
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 61
    .line 62
    .line 63
    move-result-wide v0

    .line 64
    cmp-long v2, v0, v2

    .line 65
    .line 66
    if-ltz v2, :cond_93

    .line 67
    .line 68
    aget-object v2, p0, v5

    .line 69
    .line 70
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 71
    .line 72
    .line 73
    move-result v2

    .line 74
    :try_start_49
    invoke-static {v2}, Landroid/health/connect/datatypes/MedicalResource;->validateMedicalResourceType(I)V
    :try_end_4c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_49 .. :try_end_4c} :catch_8e

    .line 75
    .line 76
    .line 77
    new-instance v3, Landroid/health/connect/ReadMedicalResourcesInitialRequest$Builder;

    .line 78
    .line 79
    invoke-direct {v3, v2}, Landroid/health/connect/ReadMedicalResourcesInitialRequest$Builder;-><init>(I)V

    .line 80
    .line 81
    .line 82
    const/4 v2, 0x2

    .line 83
    aget-object p0, p0, v2

    .line 84
    .line 85
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 86
    .line 87
    .line 88
    move-result v2

    .line 89
    if-eqz v2, :cond_64

    .line 90
    .line 91
    new-instance p0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

    .line 92
    .line 93
    invoke-virtual {v3}, Landroid/health/connect/ReadMedicalResourcesInitialRequest$Builder;->build()Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 94
    .line 95
    .line 96
    move-result-object v2

    .line 97
    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;-><init>(Landroid/health/connect/ReadMedicalResourcesInitialRequest;J)V

    .line 98
    .line 99
    .line 100
    return-object p0

    .line 101
    :cond_64
    const-string v2, ";"

    .line 102
    .line 103
    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object p0

    .line 107
    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 112
    .line 113
    .line 114
    move-result-object v2

    .line 115
    invoke-interface {p0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object p0

    .line 119
    check-cast p0, Ljava/util/Set;

    .line 120
    .line 121
    :try_start_78
    invoke-static {p0}, Landroid/health/connect/datatypes/MedicalDataSource;->validateMedicalDataSourceIds(Ljava/util/Set;)Ljava/util/Set;
    :try_end_7b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_78 .. :try_end_7b} :catch_89

    .line 122
    .line 123
    .line 124
    new-instance v2, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

    .line 125
    .line 126
    invoke-virtual {v3, p0}, Landroid/health/connect/ReadMedicalResourcesInitialRequest$Builder;->addDataSourceIds(Ljava/util/Set;)Landroid/health/connect/ReadMedicalResourcesInitialRequest$Builder;

    .line 127
    .line 128
    .line 129
    move-result-object p0

    .line 130
    invoke-virtual {p0}, Landroid/health/connect/ReadMedicalResourcesInitialRequest$Builder;->build()Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 131
    .line 132
    .line 133
    move-result-object p0

    .line 134
    invoke-direct {v2, p0, v0, v1}, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;-><init>(Landroid/health/connect/ReadMedicalResourcesInitialRequest;J)V

    .line 135
    .line 136
    .line 137
    return-object v2

    .line 138
    :catch_89
    invoke-static {v4}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 139
    .line 140
    .line 141
    const/4 p0, 0x0

    .line 142
    return-object p0

    .line 143
    :catch_8e
    invoke-static {v4}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 144
    .line 145
    .line 146
    const/4 p0, 0x0

    .line 147
    return-object p0

    .line 148
    :cond_93
    invoke-static {v4}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 149
    .line 150
    .line 151
    const/4 p0, 0x0

    .line 152
    return-object p0

    .line 153
    :cond_98
    invoke-static {v4}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 154
    .line 155
    .line 156
    const/4 p0, 0x0

    .line 157
    return-object p0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p0, p1, :cond_4

    .line 3
    .line 4
    return v0

    .line 5
    :cond_4
    instance-of v1, p1, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-eqz v1, :cond_1e

    .line 9
    .line 10
    check-cast p1, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

    .line 11
    .line 12
    iget-wide v3, p0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mLastRowId:J

    .line 13
    .line 14
    iget-wide v5, p1, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mLastRowId:J

    .line 15
    .line 16
    cmp-long v1, v3, v5

    .line 17
    .line 18
    if-nez v1, :cond_1e

    .line 19
    .line 20
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mRequest:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 21
    .line 22
    iget-object p1, p1, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mRequest:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 23
    .line 24
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    if-eqz p0, :cond_1e

    .line 29
    .line 30
    return v0

    .line 31
    :cond_1e
    return v2
.end method

.method public final hashCode()I
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mLastRowId:J

    .line 2
    .line 3
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mRequest:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 8
    .line 9
    filled-new-array {v0, p0}, [Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0
.end method

.method public final toReadableTokenString()Ljava/lang/String;
    .registers 5

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mLastRowId:J

    .line 2
    .line 3
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mRequest:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 8
    .line 9
    if-nez v1, :cond_b

    .line 10
    .line 11
    return-object v0

    .line 12
    :cond_b
    const/4 v2, 0x3

    .line 13
    new-array v2, v2, [Ljava/lang/CharSequence;

    .line 14
    .line 15
    const/4 v3, 0x0

    .line 16
    aput-object v0, v2, v3

    .line 17
    .line 18
    invoke-virtual {v1}, Landroid/health/connect/ReadMedicalResourcesInitialRequest;->getMedicalResourceType()I

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    const/4 v1, 0x1

    .line 27
    aput-object v0, v2, v1

    .line 28
    .line 29
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mRequest:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 30
    .line 31
    invoke-virtual {p0}, Landroid/health/connect/ReadMedicalResourcesInitialRequest;->getDataSourceIds()Ljava/util/Set;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    const-string v0, ";"

    .line 36
    .line 37
    invoke-static {v0, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    const/4 v0, 0x2

    .line 42
    aput-object p0, v2, v0

    .line 43
    .line 44
    const-string p0, ","

    .line 45
    .line 46
    invoke-static {p0, v2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->toReadableTokenString()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
