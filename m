Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796923341;
	b=3uLZnjDAG8fEG7IZhKf8zWK5AdYy2ks4K6Lm6hUadYQvnMQIn3a1ntYHiqvm5BwRjzZZ
	 gj+q/THv7a1e+bGxswIY1ETWYPAa/ma3jdYwgOMsWTVXfgfUU58AUDKN1Vz+XbHhMQJdV
	 RrWZlqgZYwhc0X1mu1oVQgGgIoeDqGgchga2BMbkIatcPQ7DW0zJqxuVQisO4SHpYyB+y
	 AinMLnHIWc2YdqQ6GB6ZoGRGjpre60TusXC58qAArp9oNrKdwUaIIqtAYyg1q2/5+gXZY
	 ZxrruD3V83RqF9YMf/5M/WeJL2a3q73pf7Ybnq1vSTZCBpaOq0XB+twjbeJqNlTAXDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923341;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=8JTJfN/1J7SYSh++3qKLOe6gdmK2Tu1SMMY+nA8nOxM=;
	b=WhFDwEkGRqpMZiIjYRiwPVlT3hlxNI1UXzLNgPgBftBV1HKZkkazYbs3syZBovOSSqfu
	 hYVbvGeDtE/eKx3RSlq0JhwiDiVCMmI4QTsSGqRz7F1VwPtUli4+yL+syWoxW/Wbe7n/F
	 3IOomJcFXfgryAJZyBLFU1PUvutH9As+zuXS1OFmI/jq0/TGCmb5TqJgJncGzxvP9qvXt
	 qE0SZiVN9V88E6GMXkOG+aj8Jh9SwiPxsPSjiskFcO+efCJuXpwTclmsJQmCocLZuOseW
	 mv6IOcrunDiRXxd2Fej8QsYGy2vi/JLJq99Vi96Fe2Emg/JcLeJcnqpXGtU1mlud/qQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TBwag0Ay;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.40
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010040.outbound.protection.outlook.com [52.101.193.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B2D606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 17:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TBwag0Ay
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bRZMtkYNYLj7rp0NL6jLwBanedcTRknGImmYsMweNpBUp8XJay6cn82m6hC2kGfzHXoRlaL2ICbmszvvfKAWoqv4rODLJ9UYSXRFi31cKyHFPhiACJcguxMZ9Ij/dwEfPVmG4I7T0xf4DE3MM2l3qHj0Ha62oIl9CLjYtwhtC+NVFEE2yCfTZYUUG/lmG5bw6ZoJnqHA8+evwT2zDrR6uZ86rFI9WG7G7YEagVB7g2vnMOEN7+l4xLv0sYyF7gMwo8yXA9+gdjf/dkVDUObhrN6MqB67aDXScJ8M7rfSAw3hl77c/zp8JXKDLkhHzJuOr8bunxsi14ejOenhBf93aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8JTJfN/1J7SYSh++3qKLOe6gdmK2Tu1SMMY+nA8nOxM=;
 b=K6XXLs33ERA5EBssoiPbNo4mySCH4ToxxZErxFz8YTxIe1fm2ITl9q43dB7x/ME1cxhh+Q4UjA2JcIabzVUjxYPzM7QzX5SKJaoks6KDdi4M03cGJn+Ee8a9BdjF6++NSjfPH+jFzzl1919ssgsegyG8IR//M25K/jf5DZrDFGBnBnjhe/39xZSF6ZPsBy3mK1ZrIkxcboter0SpHj+DtXJdthqt2LvWchWDgonBv8/5VqWCw/Ctq2HXyM4Nkzp79n21D0WnRAaT/ks+lNWEmaq9il7QbNdyEJyT4bNcESbcCgr6KvUyPngrnR88NQAEvD1Nc6H1sNtBwsohesV6+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=163.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8JTJfN/1J7SYSh++3qKLOe6gdmK2Tu1SMMY+nA8nOxM=;
 b=TBwag0AyQqs1B1pCMmlV2h9crpRniGyV3/Q9ibU5Ofz9WIzk2l2a1azJYpLfdclwqdXRBX7dMeApLPbIkcXM8n4w3WUh5JI9hCD+P+2VQU6sXu/CWB4UVcrI01gSj2N9dIZQwcrZt7JKSC/I6uaTf9UpUuZbIFDfug2ilwuXaKzk1zgKxDM27zzQKK/IGBkbfqZqZmsYX/bpWWuvJeP1TI7gWYF7GAftB8JwH+WGy+HFs9C4vomOp+KXi865Pvh3Ue/JeXEIcUBbTM4bgHL3u0JMm6PDAYF/2UGz+kWTn/6Io8AZYN1OaF4AItWAH7E/Fs14u8vYmvEAN2z2YmTf4Q==
Received: from PH7P220CA0151.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:33b::11)
 by EA3PR12MB326050.namprd12.prod.outlook.com (2603:10b6:303:309::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 17:22:17 +0000
Received: from BY1PEPF0001AE18.namprd04.prod.outlook.com
 (2603:10b6:510:33b:cafe::47) by PH7P220CA0151.outlook.office365.com
 (2603:10b6:510:33b::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 17:22:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BY1PEPF0001AE18.mail.protection.outlook.com (10.167.242.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 17:22:16 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 09:21:52 -0800
Received: from [10.221.144.112] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 09:21:49 -0800
Message-ID: <403b7667-3faa-42b3-98a6-3e5d08333e67@nvidia.com>
Date: Thu, 10 Dec 2026 18:21:47 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v7 1/2] bpf: Fix kfunc implicit arg inject type
 detection to prevent invalid pointer deref
To: <chenyuan_fl@163.com>
CC: <ast@kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
	<martin.lau@linux.dev>, <eddyz87@gmail.com>, <yonghong.song@linux.dev>,
	<ihor.solodrai@linux.dev>, <memxor@gmail.com>, Yuan Chen
	<chenyuan@kylinos.cn>, Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	<bpf@vger.kernel.org>
References: <20261123055708.684107-1-chenyuan_fl@163.com>
 <20261123055708.684107-2-chenyuan_fl@163.com>
 <DNCMCFPXCHIO.2EP1UER5UYFME@gmail.com>
Content-Language: en-US
From: Nirmoy Das <nirmoyd@nvidia.com>
In-Reply-To: <DNCMCFPXCHIO.2EP1UER5UYFME@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE18:EE_|EA3PR12MB326050:EE_
X-MS-Office365-Filtering-Correlation-Id: 3166ee95-1402-4e6d-8e8a-08df56e22325
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|1800799024|23010399003|4143699003|11063799006|261009223027099003|6133799003|3023799007|18002099003|22082099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	MQa22JgiW4kGIZ5iVgEQlsSD1su5WVIBmLuYwKlT6R3pO4PGKsg9rxCADyDuYVhiUhSsklxDWr6ztvW0eaBhSMHy/xK/yV3+fI9+PkUpNJGT7ETpSR65HXx8nsPDY0NvZPPRYnNNmznK6ZHPkmgjcb/aGZiul1CwrmBiKtD/76y7jITmbwnFCnCr7Kz26WeJG1P1p0/F9efatuyog9Y8saNlXYcN5Tz/hNI42UnKpK54aArDhF7imD05BtVBZFkUqxzlSaFtzBcvtYxb3omLm7S9JbO5o8JRHftHWbDiPk2nHmkht+9maZ0A8acCQfZ2l0piRXv3djjCQiqXH+flk99YgLSOfmwQkvLnTr06iEN+Vk2KzRGawQvbIULSqk30+RxMR5ADJmxgCg+2Gv1my73MD4HZJIOiU72CG099Py2BqgHh6OtFb9kZjFjiNqxAkOn58j0YR9A8tc6omw7INUFAIIFEtvFBakUnzUQtRY0RwFe0gQYkcCVf+9Qvgsqs3U4vlR/jCEIrXw9Ugu/RMhppPw+J00C8LUPo6B2s84TqASCm3N3H3Bo4mFgV+Rp8ZEMZwr9QNKWew0qaIKWBqnZ0Vnmx9ALnaDdPB7Pm4XSaoFPzVuCO0qKt8tA9Aqk3Dp5mLlEJ6a3iLR4mNhV+vJRJAuhzG4z3X1t7YL+SveDaERn1W05YOAhzSWNb6uG4kHzrv5Hc2YlZDqEx1bFdCw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(1800799024)(23010399003)(4143699003)(11063799006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LUGZfJdEpUhtX7I9k94UELp1/02TYtaSgAQYyzsIAXQHwvAvtreb4Kn1MlWJE+frmA/PT412sP1MwjwqVKAofIlHp1h5yeeKcHU4dkna5oM3R8rGvhuj5JJ+nA9wBZnLgr/xTbcMx8RsZaTgz3aWTwfdqGzmUJ/XVLZHKTycX6Z31ANMzcIJD7NpcYA+ksK2O9Rxq1Qhv+QVKi152DiPMLq0dbR6Iu9mNGy3w8sa62UVaZRScfL27kK1P6QOr0CEKMc21qZaOHzss18lt9BtL4Ty1Bgv5srzHgC1R4zKRMDsSkEEf7Yue3RSKR4nwtSGoHJILUm4flCf6zD0xO5boSoy0tskVj+0KoRTvhV8B7+3C3tbwbroOfylWlyPgcdnozc9eppTgxhr4/PHdE0i+y40p+Pxx55ukxobbssfKc4QXDqTAOI3awCI0b2uhcFY
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:22:16.1854
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3166ee95-1402-4e6d-8e8a-08df56e22325
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE18.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA3PR12MB326050

Hi Yuan Chen,

Could you please resend with AI reviews addressed.

Nirmoy

On 05.12.26 08:25, Alexei Starovoitov wrote:
> On Mon Nov 23, 2026 at 5:57 AM UTC, chenyuan_fl wrote:
>> From: Yuan Chen <chenyuan@kylinos.cn>
>>
>> When a module kfunc declares an implicit struct bpf_prog_aux * argument,
>> the verifier must identify it so the kernel injects env->prog->aux into
>> the correct register at runtime.  The original check used
>> is_kfunc_arg_prog_aux() which calls btf_types_are_same() to compare the
>> module BTF type against vmlinux.
>>
>> Root Cause
>>
>> This issue was triggered by pahole 1.30 generating module BTF with
>> incorrect type information, which caused the kernel's distilled base BTF
>> deduplication for modules to fail.  As a result, the module retained its
>> own copy of struct bpf_prog_aux with a different BTF ID than vmlinux's
>> definition.  While pahole 1.31 fixed the BTF generation issue, the kernel
>> must be robust against such inconsistencies: a BTF mismatch should result
>> in a clean rejection, not a kernel crash or information disclosure.
>>
>> When the distilled base dedup fails and btf_types_are_same() cannot match
>> the module's bpf_prog_aux type against vmlinux's, is_kfunc_arg_prog_aux()
>> returned false and the code fell through silently without setting
>> arg_prog.  The kfunc then received whatever value was in the argument
>> register and dereferenced it as a bpf_prog_aux pointer, leading to:
>>
>>    BUG: kernel invalid pointer dereference, address: 00000000000009e2
>>    RIP: bpf_prog_get_assoc_struct_ops+0xa/0xc0
>>    RDI: 0x000000000000046d (stale register value)
>>
>> In the observed crash the stale value was the process PID, causing a
>> dereference within the unmapped NULL page.  However, an attacker able to
>> control the register value -- for example by writing a BPF program that
>> explicitly sets the argument register before calling a KF_IMPLICIT_ARGS
>> kfunc -- could redirect the dereference to arbitrary kernel memory,
>> turning this into an information disclosure.  The fix ensures the
>> verifier either validates and injects the correct bpf_prog_aux pointer,
>> or rejects the program outright -- no silent fallthrough that could be
>> exploited.
>>
>> Crash Stack Trace
>>
>>    PID: 1133     TASK: ffff8881057d3900  CPU: 3    COMMAND: "test_progs"
>>     #0 machine_kexec at ffffffff812f6e26
>>     #1 __crash_kexec at ffffffff8145a788
>>     #2 crash_kexec at ffffffff8145ac24
>>     #3 oops_end at ffffffff812bb67c
>>     #4 page_fault_oops at ffffffff813053a1
>>     #5 exc_page_fault at ffffffff828e60a1
>>     #6 asm_exc_page_fault at ffffffff810012a6
>>        [exception RIP: bpf_prog_get_assoc_struct_ops+10]
>>        RIP: ffffffff815c024a  RSP: ffffc90001b57e48  RFLAGS: 00010283
>>        RAX: ffff8881057d3900  RBX: ffffc90001b57e68  RCX: ffff8881057d3900
>>        RDX: 0000607d4d1768b8  RSI: 000000000000046d  RDI: 000000000000046d
>>     #7 bpf_kfunc_multi_st_ops_test_1_assoc at ffffffffc0013a85 [bpf_testmod]
>>     #8 bpf_trace_run2 at ffffffff814f8332
>>     #9 __traceiter_sys_enter at ffffffff81415f45
>>    #10 trace_syscall_enter at ffffffff81416735
>>    #11 do_syscall_64 at ffffffff828e06a1
>>
>> Fix
>>
>> Split the combined is_kfunc_arg_ignore() || is_kfunc_arg_implicit() check
>> in get_kfunc_arg_type() so that an implicit argument that was not
>> recognized by is_kfunc_arg_prog_aux() is rejected with -EFAULT instead of
>> silently skipped.  The non-bpf_prog_aux implicit arguments handled by
>> bpf_fixup_kfunc_call() (obj_new, percpu_obj_new, obj_drop,
>> percpu_obj_drop, refcount_acquire, list_push, rbtree_add) are explicitly
>> allowed.
>>
>> All other KF_IMPLICIT_ARGS kfuncs take a struct bpf_prog_aux * argument,
>> which is matched by the preceding is_kfunc_arg_prog_aux() check and
>> injected through insn_aux_data.arg_prog, so they never reach the new
>> rejection path.
>>
>> Suggested-by: Eduard Zingerman <eddyz87@gmail.com>
>> Acked-by: Eduard Zingerman <eddyz87@gmail.com>
>> Fixes: 64e1360524b9 ("bpf: Verifier support for KF_IMPLICIT_ARGS")
>> Signed-off-by: Yuan Chen <chenyuan@kylinos.cn>
>> ---
>>   kernel/bpf/verifier.c | 20 +++++++++++++++++++-
>>   1 file changed, 19 insertions(+), 1 deletion(-)
>>
>> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
>> --- a/kernel/bpf/verifier.c
>> +++ b/kernel/bpf/verifier.c
>> @@ -14055,8 +14055,26 @@ get_kfunc_arg_type(struct bpf_verifier_env *env, struct bpf_call_arg_meta *meta,
>>   	if (is_kfunc_arg_prog_aux(meta->btf, &args[arg]))
>>   		return ARG_PTR_TO_PROG_AUX;
>>   
>> -	if (is_kfunc_arg_ignore(meta->btf, &args[arg]) || is_kfunc_arg_implicit(meta, arg))
>> +	if (is_kfunc_arg_ignore(meta->btf, &args[arg]))
>>   		return ARG_IGNORE;
>> +
>> +	if (is_kfunc_arg_implicit(meta, arg)) {
>> +		/*
>> +		 * These kfuncs have non-prog_aux implicit arguments that
>> +		 * bpf_fixup_kfunc_call() patches up after verification.
>> +		 */
>> +		if (is_bpf_obj_new_kfunc(meta->func_id) ||
>> +		    is_bpf_percpu_obj_new_kfunc(meta->func_id) ||
>> +		    is_bpf_obj_drop_kfunc(meta->func_id) ||
>> +		    is_bpf_percpu_obj_drop_kfunc(meta->func_id) ||
>> +		    is_bpf_refcount_acquire_kfunc(meta->func_id) ||
>> +		    is_bpf_list_push_kfunc(meta->func_id) ||
>> +		    is_bpf_rbtree_add_kfunc(meta->func_id))
>> +			return ARG_IGNORE;
>> +		verbose(env, "%s unrecognized implicit argument, possible BTF mismatch\n",
>> +			reg_arg_name(env, argno));
>> +		return -EFAULT;
>> +	}
> 
> Still needed?
> if so, rebase and resend
> 
> pw-bot: cr

