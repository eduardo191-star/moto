.class public Landroid/net/http/internal/org/jni_zero/GEN_JNI;
.super Ljava/lang/Object;
.source "GEN_JNI.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_AndroidInfo_fillFields(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZLjava/lang/Object;)V
    .registers 16
    .param p0, "brand"    # Ljava/lang/Object;
    .param p1, "device"    # Ljava/lang/Object;
    .param p2, "buildId"    # Ljava/lang/Object;
    .param p3, "manufacturer"    # Ljava/lang/Object;
    .param p4, "model"    # Ljava/lang/Object;
    .param p5, "type"    # Ljava/lang/Object;
    .param p6, "board"    # Ljava/lang/Object;
    .param p7, "androidBuildFingerprint"    # Ljava/lang/Object;
    .param p8, "versionIncremental"    # Ljava/lang/Object;
    .param p9, "hardware"    # Ljava/lang/Object;
    .param p10, "codename"    # Ljava/lang/Object;
    .param p11, "socManufacturer"    # Ljava/lang/Object;
    .param p12, "supportedAbis"    # Ljava/lang/Object;
    .param p13, "sdkInt"    # I
    .param p14, "isDebugAndroid"    # Z
    .param p15, "securityPatch"    # Ljava/lang/Object;

    .line 25
    invoke-static/range {p0 .. p15}, Landroid/net/http/internal/J/N;->MgxbNGCt(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZLjava/lang/Object;)V

    .line 42
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_ApkInfo_fillFields(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;ZI)V
    .registers 10
    .param p0, "hostPackageName"    # Ljava/lang/Object;
    .param p1, "hostVersionCode"    # Ljava/lang/Object;
    .param p2, "hostPackageLabel"    # Ljava/lang/Object;
    .param p3, "packageVersionCode"    # Ljava/lang/Object;
    .param p4, "packageVersionName"    # Ljava/lang/Object;
    .param p5, "packageName"    # Ljava/lang/Object;
    .param p6, "resourcesVersion"    # Ljava/lang/Object;
    .param p7, "installerPackageName"    # Ljava/lang/Object;
    .param p8, "isDebugApp"    # Z
    .param p9, "targetSdkVersion"    # I

    .line 54
    invoke-static/range {p0 .. p9}, Landroid/net/http/internal/J/N;->Mhw2Raby(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;ZI)V

    .line 65
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_ApplicationStatus_onApplicationStateChange(I)V
    .registers 1
    .param p0, "newState"    # I

    .line 68
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MNH4eSVZ(I)V

    .line 69
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_BaseFeatureMap_getNativeMap()J
    .registers 2

    .line 71
    invoke-static {}, Landroid/net/http/internal/J/N;->Mx4OAfbe()J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_CommandLine_appendSwitchWithValue(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 2
    .param p0, "switchString"    # Ljava/lang/Object;
    .param p1, "value"    # Ljava/lang/Object;

    .line 76
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MQekGyg2(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 77
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_CommandLine_appendSwitchesAndArguments(Ljava/lang/Object;)V
    .registers 1
    .param p0, "array"    # Ljava/lang/Object;

    .line 80
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MNwGN3uZ(Ljava/lang/Object;)V

    .line 81
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_CommandLine_getSwitchValue(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .param p0, "switchString"    # Ljava/lang/Object;

    .line 84
    invoke-static {p0}, Landroid/net/http/internal/J/N;->Mujd3eGQ(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_CommandLine_getSwitches()Ljava/lang/Object;
    .registers 1

    .line 87
    invoke-static {}, Landroid/net/http/internal/J/N;->Moucf8xa()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_CommandLine_hasSwitch(Ljava/lang/Object;)Z
    .registers 2
    .param p0, "switchString"    # Ljava/lang/Object;

    .line 91
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MqFRVyY5(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_CommandLine_init(Ljava/lang/Object;)V
    .registers 1
    .param p0, "args"    # Ljava/lang/Object;

    .line 94
    invoke-static {p0}, Landroid/net/http/internal/J/N;->M8x7rfKm(Ljava/lang/Object;)V

    .line 95
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_CommandLine_removeSwitch(Ljava/lang/Object;)V
    .registers 1
    .param p0, "switchString"    # Ljava/lang/Object;

    .line 98
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MHtBAPK8(Ljava/lang/Object;)V

    .line 99
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_CpuFeatures_getCoreCount()I
    .registers 1

    .line 101
    invoke-static {}, Landroid/net/http/internal/J/N;->Mr1$tPgR()I

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_CpuFeatures_getCpuFeatures()J
    .registers 2

    .line 104
    invoke-static {}, Landroid/net/http/internal/J/N;->MzMWH0Gg()J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_DeviceInfo_fillFields(Ljava/lang/Object;ZZZZIZZ)V
    .registers 8
    .param p0, "gmsVersionCode"    # Ljava/lang/Object;
    .param p1, "isTV"    # Z
    .param p2, "isAutomotive"    # Z
    .param p3, "isFoldable"    # Z
    .param p4, "isDesktop"    # Z
    .param p5, "vulkanDeqpLevel"    # I
    .param p6, "isXr"    # Z
    .param p7, "wasLaunchedOnLargeDisplay"    # Z

    .line 115
    invoke-static/range {p0 .. p7}, Landroid/net/http/internal/J/N;->M3Ci6c$u(Ljava/lang/Object;ZZZZIZZ)V

    .line 124
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_EarlyTraceEvent_recordEarlyAsyncBeginEvent(Ljava/lang/Object;JJ)V
    .registers 5
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "id"    # J
    .param p3, "timeNanos"    # J

    .line 129
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/J/N;->MvRMd1HR(Ljava/lang/Object;JJ)V

    .line 130
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_EarlyTraceEvent_recordEarlyAsyncEndEvent(JJ)V
    .registers 4
    .param p0, "id"    # J
    .param p2, "timeNanos"    # J

    .line 134
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->MrdIsdqM(JJ)V

    .line 135
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_EarlyTraceEvent_recordEarlyBeginEvent(Ljava/lang/Object;JIJ)V
    .registers 6
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "timeNanos"    # J
    .param p3, "threadId"    # I
    .param p4, "threadMillis"    # J

    .line 141
    invoke-static/range {p0 .. p5}, Landroid/net/http/internal/J/N;->MmtlZLEt(Ljava/lang/Object;JIJ)V

    .line 142
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_EarlyTraceEvent_recordEarlyEndEvent(Ljava/lang/Object;JIJ)V
    .registers 6
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "timeNanos"    # J
    .param p3, "threadId"    # I
    .param p4, "threadMillis"    # J

    .line 148
    invoke-static/range {p0 .. p5}, Landroid/net/http/internal/J/N;->MqNLdqq$(Ljava/lang/Object;JIJ)V

    .line 149
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_EarlyTraceEvent_recordEarlyToplevelBeginEvent(Ljava/lang/Object;JIJ)V
    .registers 6
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "timeNanos"    # J
    .param p3, "threadId"    # I
    .param p4, "threadMillis"    # J

    .line 155
    invoke-static/range {p0 .. p5}, Landroid/net/http/internal/J/N;->MWgmiwNh(Ljava/lang/Object;JIJ)V

    .line 156
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_EarlyTraceEvent_recordEarlyToplevelEndEvent(Ljava/lang/Object;JIJ)V
    .registers 6
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "timeNanos"    # J
    .param p3, "threadId"    # I
    .param p4, "threadMillis"    # J

    .line 162
    invoke-static/range {p0 .. p5}, Landroid/net/http/internal/J/N;->MFkrLkZy(Ljava/lang/Object;JIJ)V

    .line 163
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_FeatureList_isInitialized()Z
    .registers 1

    .line 165
    invoke-static {}, Landroid/net/http/internal/J/N;->MwQmUFpR()Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_FeatureMap_getFieldTrialParamByFeature(JLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .param p0, "featureMap"    # J
    .param p2, "featureName"    # Ljava/lang/Object;
    .param p3, "paramName"    # Ljava/lang/Object;

    .line 171
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->MS5iDqPd(JLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_FeatureMap_getFieldTrialParamByFeatureAsBoolean(JLjava/lang/Object;Ljava/lang/Object;Z)Z
    .registers 6
    .param p0, "featureMap"    # J
    .param p2, "featureName"    # Ljava/lang/Object;
    .param p3, "paramName"    # Ljava/lang/Object;
    .param p4, "defaultValue"    # Z

    .line 178
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/J/N;->M10u5cz1(JLjava/lang/Object;Ljava/lang/Object;Z)Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_FeatureMap_getFieldTrialParamByFeatureAsDouble(JLjava/lang/Object;Ljava/lang/Object;D)D
    .registers 8
    .param p0, "featureMap"    # J
    .param p2, "featureName"    # Ljava/lang/Object;
    .param p3, "paramName"    # Ljava/lang/Object;
    .param p4, "defaultValue"    # D

    .line 189
    invoke-static/range {p0 .. p5}, Landroid/net/http/internal/J/N;->MfCHAiPS(JLjava/lang/Object;Ljava/lang/Object;D)D

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_FeatureMap_getFieldTrialParamByFeatureAsInt(JLjava/lang/Object;Ljava/lang/Object;I)I
    .registers 6
    .param p0, "featureMap"    # J
    .param p2, "featureName"    # Ljava/lang/Object;
    .param p3, "paramName"    # Ljava/lang/Object;
    .param p4, "defaultValue"    # I

    .line 200
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/J/N;->MvZMBjff(JLjava/lang/Object;Ljava/lang/Object;I)I

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_FeatureMap_getFlattedFieldTrialParamsForFeature(JLjava/lang/Object;)Ljava/lang/Object;
    .registers 4
    .param p0, "featureMap"    # J
    .param p2, "featureName"    # Ljava/lang/Object;

    .line 209
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->M1XRAYfk(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_FeatureMap_isEnabled(JLjava/lang/Object;)Z
    .registers 4
    .param p0, "featureMap"    # J
    .param p2, "featureName"    # Ljava/lang/Object;

    .line 214
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->MrIEB$vV(JLjava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_Features_getFieldTrialParamByFeatureAsBoolean(JLjava/lang/Object;Z)Z
    .registers 5
    .param p0, "featurePointer"    # J
    .param p2, "paramName"    # Ljava/lang/Object;
    .param p3, "defaultValue"    # Z

    .line 220
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->Mk3652TB(JLjava/lang/Object;Z)Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_Features_getFieldTrialParamByFeatureAsString(JLjava/lang/Object;)Ljava/lang/Object;
    .registers 4
    .param p0, "featurePointer"    # J
    .param p2, "paramName"    # Ljava/lang/Object;

    .line 225
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->M$mynhbb(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_Features_isEnabled(J)Z
    .registers 3
    .param p0, "featurePointer"    # J

    .line 229
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->M2K9zHuv(J)Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_FieldTrialList_createFieldTrial(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3
    .param p0, "trialName"    # Ljava/lang/Object;
    .param p1, "groupName"    # Ljava/lang/Object;

    .line 234
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MIqXkHim(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_FieldTrialList_findFullName(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .param p0, "trialName"    # Ljava/lang/Object;

    .line 238
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MQY2WNSt(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_FieldTrialList_getVariationParameter(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .param p0, "trialName"    # Ljava/lang/Object;
    .param p1, "parameterKey"    # Ljava/lang/Object;

    .line 243
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->McpZgemr(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_FieldTrialList_logActiveTrials()V
    .registers 0

    .line 246
    invoke-static {}, Landroid/net/http/internal/J/N;->Mrnc9EA0()V

    .line 247
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_FieldTrialList_trialExists(Ljava/lang/Object;)Z
    .registers 2
    .param p0, "trialName"    # Ljava/lang/Object;

    .line 250
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MFTxiuwy(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_FileUtils_getAbsoluteFilePath(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .param p0, "filePath"    # Ljava/lang/Object;

    .line 254
    invoke-static {p0}, Landroid/net/http/internal/J/N;->M$UPPUUW(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_ImportantFileWriterAndroid_writeFileAtomically(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3
    .param p0, "fileName"    # Ljava/lang/Object;
    .param p1, "data"    # Ljava/lang/Object;

    .line 259
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->M$fFhBvP(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_InputHintChecker_failedToInitializeForTesting()Z
    .registers 1

    .line 262
    invoke-static {}, Landroid/net/http/internal/J/N;->MOYcngvt_ForTesting()Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_InputHintChecker_hasInputForTesting()Z
    .registers 1

    .line 265
    invoke-static {}, Landroid/net/http/internal/J/N;->MbuhdCEc_ForTesting()Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_InputHintChecker_hasInputWithThrottlingForTesting()Z
    .registers 1

    .line 268
    invoke-static {}, Landroid/net/http/internal/J/N;->MwgwUwWD_ForTesting()Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_InputHintChecker_isInitializedForTesting()Z
    .registers 1

    .line 271
    invoke-static {}, Landroid/net/http/internal/J/N;->Mmec2qDS_ForTesting()Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_InputHintChecker_onCompositorViewHolderTouchEvent()V
    .registers 0

    .line 274
    invoke-static {}, Landroid/net/http/internal/J/N;->MA$97Z8F()V

    .line 275
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_InputHintChecker_setIsAfterInputYieldForTesting(Z)V
    .registers 1
    .param p0, "after"    # Z

    .line 278
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MXjpFSVD_ForTesting(Z)V

    .line 279
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_InputHintChecker_setView(Ljava/lang/Object;)V
    .registers 1
    .param p0, "view"    # Ljava/lang/Object;

    .line 282
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MVf4RGrx(Ljava/lang/Object;)V

    .line 283
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_JavaExceptionReporter_reportJavaException(ZLjava/lang/Object;)V
    .registers 2
    .param p0, "crashAfterReport"    # Z
    .param p1, "e"    # Ljava/lang/Object;

    .line 287
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MV8OQ0_F(ZLjava/lang/Object;)V

    .line 288
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_JavaExceptionReporter_reportJavaStackTrace(Ljava/lang/Object;)V
    .registers 1
    .param p0, "stackTrace"    # Ljava/lang/Object;

    .line 291
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MgjYGmOm(Ljava/lang/Object;)V

    .line 292
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_JavaHandlerThread_initializeThread(JJ)V
    .registers 4
    .param p0, "nativeJavaHandlerThread"    # J
    .param p2, "nativeEvent"    # J

    .line 296
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->Md4PGMKq(JJ)V

    .line 297
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_JavaHandlerThread_onLooperStopped(J)V
    .registers 2
    .param p0, "nativeJavaHandlerThread"    # J

    .line 300
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->My3mFe$x(J)V

    .line 301
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_JniCallbackImpl_destroy(ZJ)V
    .registers 3
    .param p0, "isRepeating"    # Z
    .param p1, "callbackPtr"    # J

    .line 305
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->MD9gONtC(ZJ)V

    .line 306
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_JniCallbackImpl_onResult(ZJLjava/lang/Object;)V
    .registers 4
    .param p0, "isRepeating"    # Z
    .param p1, "callbackPtr"    # J
    .param p3, "result"    # Ljava/lang/Object;

    .line 311
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->M55Kd_Ur(ZJLjava/lang/Object;)V

    .line 312
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_MemoryPressureListener_isTrimMemoryBackgroundCritical()Z
    .registers 1

    .line 314
    invoke-static {}, Landroid/net/http/internal/J/N;->MBzj9PCd()Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_MemoryPressureListener_onMemoryPressure(I)V
    .registers 1
    .param p0, "pressure"    # I

    .line 318
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MLD$n9i_(I)V

    .line 319
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_MemoryPressureListener_onPreFreeze()V
    .registers 0

    .line 321
    invoke-static {}, Landroid/net/http/internal/J/N;->MuQ8lP0n()V

    .line 322
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_PathService_override(ILjava/lang/Object;)V
    .registers 2
    .param p0, "what"    # I
    .param p1, "path"    # Ljava/lang/Object;

    .line 326
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MSB7r05R(ILjava/lang/Object;)V

    .line 327
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_PowerMonitor_onBatteryChargingChanged()V
    .registers 0

    .line 329
    invoke-static {}, Landroid/net/http/internal/J/N;->Mi$PTyX4()V

    .line 330
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_PowerMonitor_onThermalStatusChanged(I)V
    .registers 1
    .param p0, "thermalStatus"    # I

    .line 333
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MOTDIrwT(I)V

    .line 334
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_SysUtils_logPageFaultCountToTracing()V
    .registers 0

    .line 336
    invoke-static {}, Landroid/net/http/internal/J/N;->M4st4xcy()V

    .line 337
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_Token_createRandom()Ljava/lang/Object;
    .registers 1

    .line 339
    invoke-static {}, Landroid/net/http/internal/J/N;->MV3IS2oq()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_addViewDump(IIZZLjava/lang/Object;Ljava/lang/Object;J)V
    .registers 8
    .param p0, "id"    # I
    .param p1, "parentId"    # I
    .param p2, "isShown"    # Z
    .param p3, "isDirty"    # Z
    .param p4, "className"    # Ljava/lang/Object;
    .param p5, "resourceName"    # Ljava/lang/Object;
    .param p6, "activityProtoPtr"    # J

    .line 349
    invoke-static/range {p0 .. p7}, Landroid/net/http/internal/J/N;->Mbv0hDcy(IIZZLjava/lang/Object;Ljava/lang/Object;J)V

    .line 357
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_begin(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 2
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "arg"    # Ljava/lang/Object;

    .line 361
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MAFcqtEV(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 362
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_beginToplevel(Ljava/lang/Object;)V
    .registers 1
    .param p0, "target"    # Ljava/lang/Object;

    .line 365
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MO1nEIWD(Ljava/lang/Object;)V

    .line 366
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_beginWithIntArg(Ljava/lang/Object;I)V
    .registers 2
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "arg"    # I

    .line 370
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->M14Mo$WF(Ljava/lang/Object;I)V

    .line 371
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_end(Ljava/lang/Object;J)V
    .registers 3
    .param p0, "arg"    # Ljava/lang/Object;
    .param p1, "flow"    # J

    .line 375
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->MVebWUiP(Ljava/lang/Object;J)V

    .line 376
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_endToplevel()V
    .registers 0

    .line 378
    invoke-static {}, Landroid/net/http/internal/J/N;->M46GgbtB()V

    .line 379
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_finishAsync(J)V
    .registers 2
    .param p0, "id"    # J

    .line 381
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MQWF3ALH(J)V

    .line 382
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_initViewHierarchyDump(JLjava/lang/Object;)V
    .registers 3
    .param p0, "id"    # J
    .param p2, "list"    # Ljava/lang/Object;

    .line 386
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->MUCjATFY(JLjava/lang/Object;)V

    .line 387
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_instant(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 2
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "arg"    # Ljava/lang/Object;

    .line 391
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MD6aPlBt(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 392
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_instantAndroidIPC(Ljava/lang/Object;J)V
    .registers 3
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "durMs"    # J

    .line 396
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->Mf3t7PS$(Ljava/lang/Object;J)V

    .line 397
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_instantAndroidToolbar(III)V
    .registers 3
    .param p0, "blockReason"    # I
    .param p1, "allowReason"    # I
    .param p2, "snapshotDiff"    # I

    .line 402
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->M2tamq_V(III)V

    .line 403
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_registerEnabledObserver()V
    .registers 0

    .line 405
    invoke-static {}, Landroid/net/http/internal/J/N;->MKkesP7j()V

    .line 406
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_startActivityDump(Ljava/lang/Object;J)J
    .registers 5
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "dumpProtoPtr"    # J

    .line 410
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->MEOmYBlY(Ljava/lang/Object;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_startAsync(Ljava/lang/Object;J)V
    .registers 3
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "id"    # J

    .line 415
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->MZ$PdCrT(Ljava/lang/Object;J)V

    .line 416
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_startupActivityStart(JJ)V
    .registers 4
    .param p0, "activityId"    # J
    .param p2, "startTimeMs"    # J

    .line 420
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->MaSUjVOP(JJ)V

    .line 421
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_startupLaunchCause(JJI)V
    .registers 5
    .param p0, "activityId"    # J
    .param p2, "startTimeMs"    # J
    .param p4, "launchCause"    # I

    .line 426
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/J/N;->M3294rYQ(JJI)V

    .line 427
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_startupTimeToFirstVisibleContent2(JJJ)V
    .registers 6
    .param p0, "activityId"    # J
    .param p2, "startTimeMs"    # J
    .param p4, "durationMs"    # J

    .line 432
    invoke-static/range {p0 .. p5}, Landroid/net/http/internal/J/N;->MsyTAPGn(JJJ)V

    .line 433
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_viewHierarchyDumpEnabled()Z
    .registers 1

    .line 435
    invoke-static {}, Landroid/net/http/internal/J/N;->MEW1Intx()Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_webViewStartupFirstInstance(JJZ)V
    .registers 5
    .param p0, "startTimeMs"    # J
    .param p2, "durationMs"    # J
    .param p4, "includedGlobalStartup"    # Z

    .line 441
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/J/N;->Mp$s2221(JJZ)V

    .line 442
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_webViewStartupNotFirstInstance(JJ)V
    .registers 4
    .param p0, "startTimeMs"    # J
    .param p2, "durationMs"    # J

    .line 446
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->MtKDLtmj(JJ)V

    .line 447
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_webViewStartupStage1(JJ)V
    .registers 4
    .param p0, "startTimeMs"    # J
    .param p2, "durationMs"    # J

    .line 451
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->MasE1eLf(JJ)V

    .line 452
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_webViewStartupStartChromiumLocked(JJIII)V
    .registers 7
    .param p0, "startTimeMs"    # J
    .param p2, "durationMs"    # J
    .param p4, "startCallSite"    # I
    .param p5, "finishCallSite"    # I
    .param p6, "startupMode"    # I

    .line 459
    invoke-static/range {p0 .. p6}, Landroid/net/http/internal/J/N;->MrzUr6gx(JJIII)V

    .line 465
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_TraceEvent_webViewStartupTotalFactoryInit(JJ)V
    .registers 4
    .param p0, "startTimeMs"    # J
    .param p2, "durationMs"    # J

    .line 469
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->MtzXb4x1(JJ)V

    .line 470
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_library_1loader_LibraryLoader_libraryLoaded(I)Z
    .registers 2
    .param p0, "processType"    # I

    .line 473
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MDD1iNSa(I)Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_library_1loader_LibraryPrefetcher_prefetchNativeLibraryForWebView()V
    .registers 0

    .line 476
    invoke-static {}, Landroid/net/http/internal/J/N;->MsgN6Aw6()V

    .line 477
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_memory_MemoryPurgeManager_isOnPreFreezeMemoryTrimEnabled()Z
    .registers 1

    .line 479
    invoke-static {}, Landroid/net/http/internal/J/N;->MD9pjjib()Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_memory_MemoryPurgeManager_postDelayedPurgeTaskOnUiThread(J)V
    .registers 2
    .param p0, "delayMillis"    # J

    .line 483
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MLTzIG1o(J)V

    .line 484
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_addActionCallbackForTesting(Ljava/lang/Object;)J
    .registers 3
    .param p0, "callback"    # Ljava/lang/Object;

    .line 487
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MdDtf7zk_ForTesting(Ljava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_createHistogramSnapshotForTesting()J
    .registers 2

    .line 490
    invoke-static {}, Landroid/net/http/internal/J/N;->MfCvcF0s_ForTesting()J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_destroyHistogramSnapshotForTesting(J)V
    .registers 2
    .param p0, "snapshotPtr"    # J

    .line 494
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->Mos$sD_J_ForTesting(J)V

    .line 495
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_getHistogramSamplesForTesting(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .param p0, "name"    # Ljava/lang/Object;

    .line 498
    invoke-static {p0}, Landroid/net/http/internal/J/N;->McC8f_pL_ForTesting(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_getHistogramTotalCountForTesting(Ljava/lang/Object;J)I
    .registers 4
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "snapshotPtr"    # J

    .line 503
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->MIrcbbjH_ForTesting(Ljava/lang/Object;J)I

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_getHistogramValueCountForTesting(Ljava/lang/Object;IJ)I
    .registers 5
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "sample"    # I
    .param p2, "snapshotPtr"    # J

    .line 509
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->M32TglFt_ForTesting(Ljava/lang/Object;IJ)I

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_recordBooleanHistogram(Ljava/lang/Object;JZ)J
    .registers 6
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "nativeHint"    # J
    .param p3, "sample"    # Z

    .line 515
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->M7f36luD(Ljava/lang/Object;JZ)J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_recordExponentialHistogram(Ljava/lang/Object;JIIII)J
    .registers 9
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "nativeHint"    # J
    .param p3, "sample"    # I
    .param p4, "min"    # I
    .param p5, "max"    # I
    .param p6, "numBuckets"    # I

    .line 524
    invoke-static/range {p0 .. p6}, Landroid/net/http/internal/J/N;->MlNTe4mq(Ljava/lang/Object;JIIII)J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_recordLinearHistogram(Ljava/lang/Object;JIIII)J
    .registers 9
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "nativeHint"    # J
    .param p3, "sample"    # I
    .param p4, "min"    # I
    .param p5, "max"    # I
    .param p6, "numBuckets"    # I

    .line 533
    invoke-static/range {p0 .. p6}, Landroid/net/http/internal/J/N;->MAgYBGJm(Ljava/lang/Object;JIIII)J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_recordSparseHistogram(Ljava/lang/Object;JI)J
    .registers 6
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "nativeHint"    # J
    .param p3, "sample"    # I

    .line 539
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->MPkiUia3(Ljava/lang/Object;JI)J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_recordUserAction(Ljava/lang/Object;J)V
    .registers 3
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "millisSinceEvent"    # J

    .line 544
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->Muzl5EKR(Ljava/lang/Object;J)V

    .line 545
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_metrics_NativeUmaRecorder_removeActionCallbackForTesting(J)V
    .registers 2
    .param p0, "callbackId"    # J

    .line 548
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MPA$npB__ForTesting(J)V

    .line 549
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_metrics_StatisticsRecorderAndroid_toJson(I)Ljava/lang/Object;
    .registers 2
    .param p0, "verbosityLevel"    # I

    .line 552
    invoke-static {p0}, Landroid/net/http/internal/J/N;->ME7QJhy9(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_task_TaskRunnerImpl_destroy(J)V
    .registers 2
    .param p0, "nativeTaskRunnerAndroid"    # J

    .line 556
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MWjOcTAB(J)V

    .line 557
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_task_TaskRunnerImpl_init(II)J
    .registers 4
    .param p0, "taskRunnerType"    # I
    .param p1, "taskTraits"    # I

    .line 561
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MQBgF14N(II)J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_task_TaskRunnerImpl_postDelayedTask(JJI)V
    .registers 5
    .param p0, "nativeTaskRunnerAndroid"    # J
    .param p2, "delay"    # J
    .param p4, "taskIndex"    # I

    .line 567
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/J/N;->M$OCl0yF(JJI)V

    .line 568
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_task_TaskRunnerImpl_postDelayedTaskWithLocation(JJILjava/lang/Object;Ljava/lang/Object;I)V
    .registers 8
    .param p0, "nativeTaskRunnerAndroid"    # J
    .param p2, "delay"    # J
    .param p4, "taskIndex"    # I
    .param p5, "fileName"    # Ljava/lang/Object;
    .param p6, "functionName"    # Ljava/lang/Object;
    .param p7, "lineNumber"    # I

    .line 576
    invoke-static/range {p0 .. p7}, Landroid/net/http/internal/J/N;->MvF6LFm1(JJILjava/lang/Object;Ljava/lang/Object;I)V

    .line 583
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_base_version_1info_VersionConstantsBridge_nativeSetChannel(I)V
    .registers 1
    .param p0, "channel"    # I

    .line 586
    invoke-static {p0}, Landroid/net/http/internal/J/N;->M2vkJjKf(I)V

    .line 587
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_GURLUtils_getOrigin(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .param p0, "url"    # Ljava/lang/Object;

    .line 589
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MItN7nzK(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_HttpNegotiateAuthenticator_setResult(JILjava/lang/Object;)V
    .registers 4
    .param p0, "nativeJavaNegotiateResultWrapper"    # J
    .param p2, "status"    # I
    .param p3, "authToken"    # Ljava/lang/Object;

    .line 595
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->MMQaCdtG(JILjava/lang/Object;)V

    .line 596
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_HttpUtil_isAllowedHeader(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3
    .param p0, "headerName"    # Ljava/lang/Object;
    .param p1, "headerValue"    # Ljava/lang/Object;

    .line 600
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->ML0KiN8Z(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_NetworkActiveNotifier_notifyOfDefaultNetworkActive(J)V
    .registers 2
    .param p0, "nativePtr"    # J

    .line 604
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MlI_0nIC(J)V

    .line 605
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_NetworkChangeNotifier_notifyConnectionCostChanged(JI)V
    .registers 3
    .param p0, "nativePtr"    # J
    .param p2, "newConnectionCost"    # I

    .line 609
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->M9Wg6p7j(JI)V

    .line 610
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_NetworkChangeNotifier_notifyConnectionSubtypeChanged(JI)V
    .registers 3
    .param p0, "nativePtr"    # J
    .param p2, "subType"    # I

    .line 614
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->MuUmIvYq(JI)V

    .line 615
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_NetworkChangeNotifier_notifyConnectionTypeChanged(JIJ)V
    .registers 5
    .param p0, "nativePtr"    # J
    .param p2, "newConnectionType"    # I
    .param p3, "defaultNetId"    # J

    .line 620
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/J/N;->MMM8iihu(JIJ)V

    .line 621
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_NetworkChangeNotifier_notifyOfNetworkConnect(JJI)V
    .registers 5
    .param p0, "nativePtr"    # J
    .param p2, "netId"    # J
    .param p4, "connectionType"    # I

    .line 626
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/J/N;->MJ27dMwL(JJI)V

    .line 627
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_NetworkChangeNotifier_notifyOfNetworkDisconnect(JJ)V
    .registers 4
    .param p0, "nativePtr"    # J
    .param p2, "netId"    # J

    .line 631
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->MHsYeqFh(JJ)V

    .line 632
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_NetworkChangeNotifier_notifyOfNetworkSoonToDisconnect(JJ)V
    .registers 4
    .param p0, "nativePtr"    # J
    .param p2, "netId"    # J

    .line 636
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->M6fnb7ap(JJ)V

    .line 637
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_NetworkChangeNotifier_notifyPurgeActiveNetworkList(JLjava/lang/Object;)V
    .registers 3
    .param p0, "nativePtr"    # J
    .param p2, "activeNetIds"    # Ljava/lang/Object;

    .line 641
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->MDnAIDXL(JLjava/lang/Object;)V

    .line 642
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_ProxyChangeListener_proxySettingsChanged(J)V
    .registers 2
    .param p0, "nativePtr"    # J

    .line 645
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->M0L5XOg_(J)V

    .line 646
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_ProxyChangeListener_proxySettingsChangedTo(JLjava/lang/Object;ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 6
    .param p0, "nativePtr"    # J
    .param p2, "host"    # Ljava/lang/Object;
    .param p3, "port"    # I
    .param p4, "pacUrl"    # Ljava/lang/Object;
    .param p5, "exclusionList"    # Ljava/lang/Object;

    .line 653
    invoke-static/range {p0 .. p5}, Landroid/net/http/internal/J/N;->MY7DzEuZ(JLjava/lang/Object;ILjava/lang/Object;Ljava/lang/Object;)V

    .line 654
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_X509Util_notifyClientCertStoreChanged()V
    .registers 0

    .line 656
    invoke-static {}, Landroid/net/http/internal/J/N;->MI9xbW2j()V

    .line 657
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_X509Util_notifyTrustStoreChanged()V
    .registers 0

    .line 659
    invoke-static {}, Landroid/net/http/internal/J/N;->M4rGXpm6()V

    .line 660
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CompletionOnceCallback_run(JI)V
    .registers 3
    .param p0, "nativeCompletionOnceCallbackAdapter"    # J
    .param p2, "result"    # I

    .line 664
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->MLBPcLup(JI)V

    .line 665
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetBidirectionalStream_createBidirectionalStream(Ljava/lang/Object;JZZIZIJ)J
    .registers 12
    .param p0, "self"    # Ljava/lang/Object;
    .param p1, "urlRequestContextAdapter"    # J
    .param p3, "sendRequestHeadersAutomatically"    # Z
    .param p4, "trafficStatsTagSet"    # Z
    .param p5, "trafficStatsTag"    # I
    .param p6, "trafficStatsUidSet"    # Z
    .param p7, "trafficStatsUid"    # I
    .param p8, "networkHandle"    # J

    .line 675
    invoke-static/range {p0 .. p9}, Landroid/net/http/internal/J/N;->Me5i$f38(Ljava/lang/Object;JZZIZIJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetBidirectionalStream_destroy(J)V
    .registers 2
    .param p0, "nativePtr"    # J

    .line 687
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->M2J$rXM9(J)V

    .line 688
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetBidirectionalStream_readData(JLjava/lang/Object;II)Z
    .registers 6
    .param p0, "nativePtr"    # J
    .param p2, "byteBuffer"    # Ljava/lang/Object;
    .param p3, "position"    # I
    .param p4, "limit"    # I

    .line 694
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/J/N;->Mgxz0G6X(JLjava/lang/Object;II)Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetBidirectionalStream_sendRequestHeaders(J)V
    .registers 2
    .param p0, "nativePtr"    # J

    .line 698
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->Mc53UF_c(J)V

    .line 699
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetBidirectionalStream_start(JLjava/lang/Object;ILjava/lang/Object;Ljava/lang/Object;Z)I
    .registers 8
    .param p0, "nativePtr"    # J
    .param p2, "url"    # Ljava/lang/Object;
    .param p3, "priority"    # I
    .param p4, "method"    # Ljava/lang/Object;
    .param p5, "headers"    # Ljava/lang/Object;
    .param p6, "endOfStream"    # Z

    .line 707
    invoke-static/range {p0 .. p6}, Landroid/net/http/internal/J/N;->MHU0Oe5$(JLjava/lang/Object;ILjava/lang/Object;Ljava/lang/Object;Z)I

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetBidirectionalStream_writevData(JLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Z)Z
    .registers 7
    .param p0, "nativePtr"    # J
    .param p2, "buffers"    # Ljava/lang/Object;
    .param p3, "positions"    # Ljava/lang/Object;
    .param p4, "limits"    # Ljava/lang/Object;
    .param p5, "endOfStream"    # Z

    .line 721
    invoke-static/range {p0 .. p5}, Landroid/net/http/internal/J/N;->MXGEDoCq(JLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Z)Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetLibraryLoader_cronetInitOnInitThread(I)V
    .registers 1
    .param p0, "traceNetLogCaptureMode"    # I

    .line 730
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MNsfNPh8(I)V

    .line 731
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetLibraryLoader_getCronetVersion()Ljava/lang/Object;
    .registers 1

    .line 733
    invoke-static {}, Landroid/net/http/internal/J/N;->Msry9PQd()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetLibraryLoader_getTraceNetLogCaptureModeForTesting()I
    .registers 1

    .line 736
    invoke-static {}, Landroid/net/http/internal/J/N;->MF8QOuQT_ForTesting()I

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetLibraryLoader_nativeInit(Z)V
    .registers 1
    .param p0, "initializePerfetto"    # Z

    .line 740
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MhZseby5(Z)V

    .line 741
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetLibraryLoader_setMinLogLevel(I)V
    .registers 1
    .param p0, "loggingLevel"    # I

    .line 744
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MprbsmzI(I)V

    .line 745
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUploadDataStream_attachUploadDataToRequest(Ljava/lang/Object;JJ)J
    .registers 7
    .param p0, "caller"    # Ljava/lang/Object;
    .param p1, "urlRequestAdapter"    # J
    .param p3, "length"    # J

    .line 750
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/J/N;->McsCbkZX(Ljava/lang/Object;JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUploadDataStream_createAdapterForTesting(Ljava/lang/Object;)J
    .registers 3
    .param p0, "caller"    # Ljava/lang/Object;

    .line 754
    invoke-static {p0}, Landroid/net/http/internal/J/N;->Mlzo2LPB_ForTesting(Ljava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUploadDataStream_createUploadDataStreamForTesting(Ljava/lang/Object;JJ)J
    .registers 7
    .param p0, "caller"    # Ljava/lang/Object;
    .param p1, "length"    # J
    .param p3, "adapter"    # J

    .line 760
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/J/N;->MVrNE9h4_ForTesting(Ljava/lang/Object;JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUploadDataStream_destroy(J)V
    .registers 2
    .param p0, "nativePtr"    # J

    .line 764
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MWUpE0KZ(J)V

    .line 765
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUploadDataStream_onReadSucceeded(JIZ)V
    .registers 4
    .param p0, "nativePtr"    # J
    .param p2, "bytesRead"    # I
    .param p3, "finalChunk"    # Z

    .line 770
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->MKeB5Z1x(JIZ)V

    .line 771
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUploadDataStream_onRewindSucceeded(J)V
    .registers 2
    .param p0, "nativePtr"    # J

    .line 774
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MznRqew2(J)V

    .line 775
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_addPkp(JLjava/lang/Object;Ljava/lang/Object;ZJ)V
    .registers 7
    .param p0, "urlRequestContextConfig"    # J
    .param p2, "host"    # Ljava/lang/Object;
    .param p3, "hashes"    # Ljava/lang/Object;
    .param p4, "includeSubdomains"    # Z
    .param p5, "expirationTime"    # J

    .line 855
    invoke-static/range {p0 .. p6}, Landroid/net/http/internal/J/N;->Mr$wyHL6(JLjava/lang/Object;Ljava/lang/Object;ZJ)V

    .line 861
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_addQuicHint(JLjava/lang/Object;II)V
    .registers 5
    .param p0, "urlRequestContextConfig"    # J
    .param p2, "host"    # Ljava/lang/Object;
    .param p3, "port"    # I
    .param p4, "alternatePort"    # I

    .line 867
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/J/N;->MpxqVVOv(JLjava/lang/Object;II)V

    .line 868
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_configureNetworkQualityEstimatorForTesting(JZZZ)V
    .registers 5
    .param p0, "nativePtr"    # J
    .param p2, "useLocalHostRequests"    # Z
    .param p3, "useSmallerResponses"    # Z
    .param p4, "disableOfflineCheck"    # Z

    .line 874
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/J/N;->MkNKvfmy_ForTesting(JZZZ)V

    .line 879
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_createRequestContextAdapter(J)J
    .registers 4
    .param p0, "urlRequestContextConfig"    # J

    .line 882
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MnNyeJY2(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_createRequestContextConfig(Ljava/lang/Object;)J
    .registers 3
    .param p0, "serializedRequestContextConfigOptions"    # Ljava/lang/Object;

    .line 886
    invoke-static {p0}, Landroid/net/http/internal/J/N;->MX3Zmqfe(Ljava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_destroy(J)V
    .registers 2
    .param p0, "nativePtr"    # J

    .line 890
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MV6e$hDC(J)V

    .line 891
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_flushWritePropertiesForTesting(J)V
    .registers 2
    .param p0, "nativePtr"    # J

    .line 894
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MEadAil6_ForTesting(J)V

    .line 895
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_initRequestContextOnInitThread(JLjava/lang/Object;)V
    .registers 3
    .param p0, "nativePtr"    # J
    .param p2, "self"    # Ljava/lang/Object;

    .line 899
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->M0KHIZbC(JLjava/lang/Object;)V

    .line 900
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_provideRTTObservations(JZ)V
    .registers 3
    .param p0, "nativePtr"    # J
    .param p2, "should"    # Z

    .line 904
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->MX9voaIK(JZ)V

    .line 905
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_provideThroughputObservations(JZ)V
    .registers 3
    .param p0, "nativePtr"    # J
    .param p2, "should"    # Z

    .line 909
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->MJ48wkPC(JZ)V

    .line 910
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_startNetLogToDisk(JLjava/lang/Object;ZI)V
    .registers 5
    .param p0, "nativePtr"    # J
    .param p2, "dirPath"    # Ljava/lang/Object;
    .param p3, "logAll"    # Z
    .param p4, "maxSize"    # I

    .line 916
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/J/N;->M7HRwdsY(JLjava/lang/Object;ZI)V

    .line 917
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_startNetLogToFile(JLjava/lang/Object;Z)Z
    .registers 5
    .param p0, "nativePtr"    # J
    .param p2, "fileName"    # Ljava/lang/Object;
    .param p3, "logAll"    # Z

    .line 922
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->MjKbw6ye(JLjava/lang/Object;Z)Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequestContext_stopNetLog(J)V
    .registers 2
    .param p0, "nativePtr"    # J

    .line 926
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MgKRFEvj(J)V

    .line 927
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequest_addRequestHeader(JLjava/lang/Object;Ljava/lang/Object;)Z
    .registers 5
    .param p0, "nativePtr"    # J
    .param p2, "name"    # Ljava/lang/Object;
    .param p3, "value"    # Ljava/lang/Object;

    .line 780
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/J/N;->MOZCEJm1(JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequest_createRequestAdapter(Ljava/lang/Object;JLjava/lang/Object;IZZZIZIILjava/lang/Object;Ljava/lang/Object;IILjava/lang/Object;J)J
    .registers 21
    .param p0, "self"    # Ljava/lang/Object;
    .param p1, "urlRequestContextAdapter"    # J
    .param p3, "url"    # Ljava/lang/Object;
    .param p4, "priority"    # I
    .param p5, "disableCache"    # Z
    .param p6, "disableConnectionMigration"    # Z
    .param p7, "trafficStatsTagSet"    # Z
    .param p8, "trafficStatsTag"    # I
    .param p9, "trafficStatsUidSet"    # Z
    .param p10, "trafficStatsUid"    # I
    .param p11, "idempotency"    # I
    .param p12, "dictionarySha256Hash"    # Ljava/lang/Object;
    .param p13, "dictionary"    # Ljava/lang/Object;
    .param p14, "dictionaryPosition"    # I
    .param p15, "dictionaryCapacity"    # I
    .param p16, "dictionaryId"    # Ljava/lang/Object;
    .param p17, "networkHandle"    # J

    .line 800
    invoke-static/range {p0 .. p18}, Landroid/net/http/internal/J/N;->MolIesir(Ljava/lang/Object;JLjava/lang/Object;IZZZIZIILjava/lang/Object;Ljava/lang/Object;IILjava/lang/Object;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequest_destroy(JZ)V
    .registers 3
    .param p0, "nativePtr"    # J
    .param p2, "sendOnCanceled"    # Z

    .line 822
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->M$1_Tyg7(JZ)V

    .line 823
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequest_followDeferredRedirect(J)V
    .registers 2
    .param p0, "nativePtr"    # J

    .line 826
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MWdy2oAm(J)V

    .line 827
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequest_getStatus(JLjava/lang/Object;)V
    .registers 3
    .param p0, "nativePtr"    # J
    .param p2, "listener"    # Ljava/lang/Object;

    .line 831
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->Mhp93Kuj(JLjava/lang/Object;)V

    .line 832
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequest_readData(JLjava/lang/Object;II)Z
    .registers 6
    .param p0, "nativePtr"    # J
    .param p2, "byteBuffer"    # Ljava/lang/Object;
    .param p3, "position"    # I
    .param p4, "capacity"    # I

    .line 838
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/J/N;->M9LEI6Z4(JLjava/lang/Object;II)Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequest_setHttpMethod(JLjava/lang/Object;)Z
    .registers 4
    .param p0, "nativePtr"    # J
    .param p2, "method"    # Ljava/lang/Object;

    .line 843
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->M9lVpORV(JLjava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_CronetUrlRequest_start(J)V
    .registers 2
    .param p0, "nativePtr"    # J

    .line 847
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MU0Zpm0S(J)V

    .line 848
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_ProxyCallbackRequestImpl_cancel(J)V
    .registers 2
    .param p0, "nativeProxyCallbackRequestAdapter"    # J

    .line 930
    invoke-static {p0, p1}, Landroid/net/http/internal/J/N;->MdOjqWZD(J)V

    .line 931
    return-void
.end method

.method public static blacklist android_net_http_internal_org_chromium_net_impl_ProxyCallbackRequestImpl_proceed(JLjava/lang/Object;)Z
    .registers 4
    .param p0, "nativeProxyCallbackRequestAdapter"    # J
    .param p2, "extraHeaders"    # Ljava/lang/Object;

    .line 935
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/J/N;->Ml$A3x0x(JLjava/lang/Object;)Z

    move-result v0

    return v0
.end method
