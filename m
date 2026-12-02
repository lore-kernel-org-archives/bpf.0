Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.117
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796249895;
	b=CpFtYwremIBz8ruEY7pZBklrbogPYXLaFpmyxOxnBCv7d3mCBxom3P9B5uDomMUnCFni
	 HWHLW71ndPAxWrrPbB7x+g3i01v93J/QPfCDeG5j6FM8b7V0faKWCR7iKFhuPciZTxbVn
	 e8Ckbz4HV105KT58/0k+jqkZ2JKaJqxmnmNIP7Ba9L1BMb7jDOUYw07ap6phygYOqdIfb
	 NBad5ndb1JX4brycUCzCphG1CHq3pEoxYUM1IoGpxrHEQsJV1QA/Hp+cgZfQX0wTYF2Lw
	 bwqLih2Xp3nYWzDreiG3EkaAKo84yHAEd4EZGFhmFtaD+5s6RbY7lCSGSC9C9CKhRjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249895;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=VMPqnglcx/8fYkWaUnxwGzXGp6sRbY1RILKYoC4Kk5A=;
	b=RyqrE/HA4kDKPentIKhIG6p5rcLH5N9L0s56wCEAlnLRR9AUOFKdXabgNYqRnUGEX9FQ
	 Loe32DFz4jLxug7tRAQv2A4G00hY/s6Dv01dOvtSPnF7JHCRP0vEOIegwpT4+EwiEYnOO
	 nXrG3CHHPjrOGAYFbfDYu3lqcSSgpOY0Eb2id4CZEXUy8sBqbeNoqgaFQtMACfwRP5kh3
	 gB3uJvRV34350poU41fyPA3baHGEAubSsaZa6lF/LvTq7yPqgk39gKmk0nzyLFVewqOZM
	 TnunzGDrfUDU2WwKNG4hQ+0evHxKfYFuye739a6h1h4iTytscKrMlQrXLgKvWG8zQ8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=yacoub.de;
	spf=pass smtp.mailfrom=yacoub.de;
	dkim=pass header.d=yacoub.de header.i=@yacoub.de header.a=rsa-sha256 header.s=selector1 header.b=cRy0P+XR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.117
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11023117.outbound.protection.outlook.com [52.101.72.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481C8606A322
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 22:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 481C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yacoub.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yacoub.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yacoub.de header.i=@yacoub.de header.a=rsa-sha256 header.s=selector1 header.b=cRy0P+XR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kw/HKa9O5yDeAf+5Fc4w+w6OhFDv7e39LNib8GLPOytDEspUb82NQ4KMWu9l2SlncLVudj45vTKXIri+3Ya0Ln1pypguzDddf5xlHKc9BS1Jwd7oTP0xdwzSS05lbi6AVPbddoUvpMi+MpYQcS/c3JGJFXadxRxiLRfjt7rNfCdqk2BykHgmuop55g+gMC8yfJEGfd0Dy2FWyIb36RizTk1haSRGPwnsQkVNyVyZ6au46vv8+kPPJuoCjIDgfKyCnfI9FYIDwqGxcwLJ5OJa/9Hme5KQcuQymexc4LTjw9GAhHgyj2UFp6UHgsZbBxaK4JezKRZWcV5iLZYwc4GPAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VMPqnglcx/8fYkWaUnxwGzXGp6sRbY1RILKYoC4Kk5A=;
 b=v17t02VY/vsbBCQnsgkkCf2Sp0iqa+R+p3k4LoA2T4JyY0WMWvon96rgnEW+mjt2bSjV61e9/WMV3lslLiZLfBmj8+CktQblawhS+xS2JR33xgV1877aEUlCMik9v1T7Sx47wsh9T2pX31o29uTfWlq2qjfeSQkssEcg2arFvnEuuLIbAmeyYb76rCG52y4Tx476T53FMfvjsCRy9jspvl+H0wQCDw6662BkIVWSMx58tMhLEw85xNEn2NXYNcW3lm7V01n2SbG1+EUx2y4ieK5R9XKamuVfkb/Mkm+UIMmdp3tqNHi/xB4123CTrAyiD/XrTvPy6f+oVB43QfCkag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=yacoub.de; dmarc=pass action=none header.from=yacoub.de;
 dkim=pass header.d=yacoub.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yacoub.de;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VMPqnglcx/8fYkWaUnxwGzXGp6sRbY1RILKYoC4Kk5A=;
 b=cRy0P+XRuYH14RkNIZtw+k19d8Ceu2x0BdU2vCp9Psxv+vEVm7vyMR4RAqSyWh3mRmX5xgTLNMgdBqZ/WFKsCUCwCbd4DYg56POwoRXz+Y0uk8UNkamj5fFtyM10YTzmNrBfOXEpeLKpXl07jE38h2R3W3gLNv8dUqbvwJeSaxrn19ulaFBpouTOhZuK5bPh/Stx7aWTKLus6mdPzyhGE6Lqtkb5N5VrRny36oVdRd96e+T6ReYrG0sLIXU/KwSvgnsfB8e4dLngIbXEQVw/56Nwotz7viZr6TTwxRLgwwgMWklctfGUQXoVnuiHFOTdgqF7hxJYFnl+IakMxRZeuw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=yacoub.de;
Received: from MRWPR04MB12069.eurprd04.prod.outlook.com (2603:10a6:501:99::13)
 by PAXPR04MB8141.eurprd04.prod.outlook.com (2603:10a6:102:1bf::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:18:10 +0000
Received: from MRWPR04MB12069.eurprd04.prod.outlook.com
 ([fe80::37b9:4b72:7864:5809]) by MRWPR04MB12069.eurprd04.prod.outlook.com
 ([fe80::37b9:4b72:7864:5809%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:18:10 +0000
From: Ramin Moussavi <ramin.moussavi@yacoub.de>
To: bpf@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Dave Thaler <dthaler1968@googlemail.com>
Subject: [PATCH bpf-next 1/1] selftests/bpf: Check shift counts across operand register pairs
Date: Wed,  2 Dec 2026 23:18:01 +0100
Message-ID: <20261202221801.3863568-2-ramin.moussavi@yacoub.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202221801.3863568-1-ramin.moussavi@yacoub.de>
References: <20261202221801.3863568-1-ramin.moussavi@yacoub.de>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA3P292CA0014.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2c::15) To MRWPR04MB12069.eurprd04.prod.outlook.com
 (2603:10a6:501:99::13)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MRWPR04MB12069:EE_|PAXPR04MB8141:EE_
X-MS-Office365-Filtering-Correlation-Id: 239a48f0-6c6b-4cca-cea1-08df50c225d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|260925021311599003|56012099006|260925022911599003|260925021911599003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003|261026140227099003|261021123027099003|10067099003|261009223027099003|11063799006|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	dESdSWEZ40AotOTs/fxaHhz3o1UU9KpEI66ks6cijvfbabQMl6dtfZYRFNLVIg7vlXTCXN3rhamjxi6enq64qXJtUZjvNgH0bIbS3VY1gGCuUp+rZAU6mur6R21sFgJ0VauMVyedmmxB5ii2M26RePCGKa+h4fnUuvZ2pwwIEE/GLFVgdghX5FwgUAm0TayXul3MlbyFGAvvTDy6MxFfL6mxMfvfm36d5sLsxtBDfYnZBbaX88y8DOF8pXi2y7Y4+FwmO5ufEaadC5ivy3BAdImxjo8uZAJgzXNlQp79wFiFGqzdbMqoo+6JRCzRV3Q/yG6O38pit92FFw8jHFc3nSbUs83D8Z4SIkFTNvwidfwi4WMRr+EijlAX/OrZHjpUx78GaV1HSxBj4nS444SY195yc0KV1jv6Ch+WnK4yjY6NJpKmPRJ0bdOxkW7IY0iGrHqsf44qHEyLxo4+e398++irm6QV3hclcnyh7eXex0f/fkH2Hz18twxl+eq/wdj4RholXxjZA08A2Jh1khqAXAyzyFA2EwNwiz55TTFYAa6NkHsmnwSw2iEpHQVQlX0WEJ/K5xR+Gf3HyHDgkpy3agZSmz9Zp+ULFyLm4no8/whJRjneoMct+vLhqQr3snsJ6tEgqMxiN2t+NkPxtKD4ll1lL4vR/T1qBLgsInsf9+k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MRWPR04MB12069.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(260925021311599003)(56012099006)(260925022911599003)(260925021911599003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261021123027099003)(10067099003)(261009223027099003)(11063799006)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?aFlURE2LC1eVsm82DHP5ZUon5ChnPNSWc6C+iKcYQkPvYOD+sDh1yjS8lb6A?=
 =?us-ascii?Q?xG68OJkzCEYyFTFUxy17al2qq0n+a8pv0B0S4PL9eSce9b9TJiUiZLWJPt74?=
 =?us-ascii?Q?uI+HGRKT6O1/7Zi5EXRaCm7PibOvhEJX0twwcCXMRoSOHmHo6XlxF/qSaSRm?=
 =?us-ascii?Q?JLJQc+Btnw32vjqDhIyEH8DGgi0H31IzOFrctdrFEzUNypohSq21RdwpvowO?=
 =?us-ascii?Q?IzAql/6nyjDwP+ThJrt0L63Z+lOUp/MKQnzyeY+Ay4ycgCGZMdXiFBPJIQxu?=
 =?us-ascii?Q?kOHzxoq297My2c9DDLckKVaVPhaLjpTtXm+cgv7eEWq/96hUDizWFoa53hhI?=
 =?us-ascii?Q?oon2Ur2L5i34BJ/uNf870Y5NJPxLy9rNljKRGry+THUCvCyMSBJBN543P6Ma?=
 =?us-ascii?Q?xUX3xpONnewiGXFh1KDmxDICjXmpuqljgIIqyGCMjYJBR8jiQdNTCD5ka6tS?=
 =?us-ascii?Q?aXTwplxUAdoYBUG7xfUhAdZqrzu6f660TBG6L7pn7Z6q1sK0z/z8iu3GSonq?=
 =?us-ascii?Q?HLo/eZ60cTBgE1/eECbNA1U6D/7xIwclI32PfRquVJJmvF7Jvut8IBYvptjD?=
 =?us-ascii?Q?ujy8DfEe6kAO7VHs7bdHPNR0wepQTiAz5cw1HMMm7V+Qy5T5wqIzkRAd3uU/?=
 =?us-ascii?Q?rSqJ7Mym26sXXVu7xFyTeDpGlR0d7nNHStaHgDeDiBIB31Fss4EcR7eQkaym?=
 =?us-ascii?Q?u9RLoexphcH5aoI96ZeEGJz61d12hP1cSTKHLfSe/X5pAJcB2k+pSdgwEh4f?=
 =?us-ascii?Q?EdCH0JZvOgnOsz7Kwscjd4LK1Ck9YB+zoME1gZEvw926CGeA7JSYotT8x15D?=
 =?us-ascii?Q?Bwg+wDuhsYGzVYdsxOItuRykMdBv2z1GHyblyf80KVru/P6aa4c+HHJeqV3b?=
 =?us-ascii?Q?+DuKUK4R5ykL0w7fceuz/EK3ALIRPJJ3uTp5jqY6+q9g7ipU3mmr2UM7EUtE?=
 =?us-ascii?Q?IihRuyyH9uSE1D9itc7kTJOQsh2LqaOE1oPJxho3VaKCm3z3jQkVe8zBhaWn?=
 =?us-ascii?Q?viexLsXgQQK0mCLxVNzyRCFi3IJxiqX/iGhM0cyFpi/fsvO52STsLsCbUMem?=
 =?us-ascii?Q?6AxHoOEFhGDZi9zaCMkayBTs+E50Rb0W+A3t9Ilifd2AcS80iSuHkXK8nGih?=
 =?us-ascii?Q?L1f50BPz6HLvEAeM52OAw8MXq34qBU4DbXmlfFc/PGf7lA1g2AItJNbn+B9z?=
 =?us-ascii?Q?n7gVhej1QxlBUy7Lpj/UZgfzVCUmh/NTAi/joq6kEt0EDrkQOBIo8TdfGkXL?=
 =?us-ascii?Q?ZCtAMIRPCgc6P56ukm+67eBYazYMv2t8VXdhddBY2q0S5NpZonUHBCbxRVEX?=
 =?us-ascii?Q?h3m85Hw17vrne5LdCBhA/56tE+mfZXTpSTNrPiTDBh5rTtxLLuyI+nwpIrOC?=
 =?us-ascii?Q?7J8ApnjTIyYID9DnX+La/5hNem/4u1Av2/KbULtBcAY2klIK5N9OoJpBLqVd?=
 =?us-ascii?Q?vNyKRfE4ub/xLiVfNJz+Mzd3RwIvWQCfcDKL0HCVWg0s+3sckH0PcLJ7P71/?=
 =?us-ascii?Q?XvMhPvjBP3u+uK3L4/Zh9ST+B8jihDT+/Bi+iR5cEV53YyGz1u3todPSaPDD?=
 =?us-ascii?Q?YQXYizJOEas4BdoM7LYw45wSQ+482zex1lvLDRxWHDvKN4JNA7n5z4x/Ybmo?=
 =?us-ascii?Q?wGx/zcsHFtdYWd+IxZY14sGTzmMrpCMez/p94wqGGkn+q8sqskvob6izaX3v?=
 =?us-ascii?Q?ygVJl4gZhCQOMOgDAylrid0HwzoGBF8QLap2gWLIudVkno8uuOxR8/eAraWv?=
 =?us-ascii?Q?CwjKD3cbDQ=3D=3D?=
X-OriginatorOrg: yacoub.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 239a48f0-6c6b-4cca-cea1-08df50c225d3
X-MS-Exchange-CrossTenant-AuthSource: MRWPR04MB12069.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:18:09.9907
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2e96c4fa-c0f0-4eed-b0b5-8f85f5e8376c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 47HPOjX8s+/SXvjDFzFFdBP/pesJGe4yxEHanufFka30oQ7d21WE9ubAmO8oKnvQzaoqxYGWkHjIqHZ7H8FPuyFXwXI6tn3aD0z2M/cUnAk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8141

jit_insns covers the masking of shift counts in shift_counts, but every
case uses the same two registers, r1 for the value and r2 for the count.
A 32-bit JIT does not treat all BPF registers alike -- arm32 keeps r0,
r1 and r6 in hardware registers and spills the rest to a stack scratch
area -- so one fixed pair reaches the shift through one path, and the
others go untested.  The register pair sweep that would cover them,
alu_reg_pairs, masks the count to 0..31 before it starts.

Run the counts over all pairs as well.  Three counts and one value are
enough: the pairs are what is being varied, and 32, 64 and -1 each take
a different branch in the JITs I looked at.  That is 300 more cases per
operation and width, 18 more program loads in all.  Name the pair in
the failure message, since with rd == rs the two inputs are the same
value and nothing else tells the cases apart.

Measured on bpf-next under qemu with the JIT enabled:

                                        arm32   x86-32   ppc32
    alu*_*_x counts beyond the width      112       24      47
    alu*_*_x counts over register pairs  1220      300     520

rd == rs earns the cases on its own.  On ppc32 every one of the 47 the
existing test finds is a 32-bit shift; the only 64-bit failures are in
>>= and s>>=, on the diagonal, 10 pairs each.  That JIT shifts into the
destination registers and writes the low word before it has read the
count for the last time, which can only go wrong when the two are the
same register.  No fixed pair reaches it.

x86-32 is the other case: the sweep finds no new kind of failure there,
only the same 64-bit one in all 100 pairs.

Signed-off-by: Ramin Moussavi <ramin.moussavi@yacoub.de>
---
 .../selftests/bpf/prog_tests/jit_insns.c      | 68 ++++++++++++++++++-
 1 file changed, 66 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/jit_insns.c b/tools/testing/selftests/bpf/prog_tests/jit_insns.c
index 0aaab23a2eef8..4d67e7db38a1b 100644
--- a/tools/testing/selftests/bpf/prog_tests/jit_insns.c
+++ b/tools/testing/selftests/bpf/prog_tests/jit_insns.c
@@ -2,6 +2,7 @@
 /* Copyright (c) 2026 Isovalent */
 
 #include <endian.h>
+#include <stdarg.h>
 #include <stdint.h>
 #include <test_progs.h>
 #include <bpf/btf.h>
@@ -29,6 +30,7 @@ struct batch {
 	struct sweep_ctx ctx;
 	__u64 exp[NR_CASES][4];
 	__u8 nr_out[NR_CASES];
+	char note[NR_CASES][12];
 	int nr;
 	char desc[80];
 };
@@ -102,8 +104,9 @@ static void batch_flush(struct batch *b)
 			for (j = 0; j < b->nr_out[k]; j++) {
 				if (b->ctx.out[k][j] == b->exp[k][j])
 					continue;
-				snprintf(buf, sizeof(buf), "%s: in0=0x%llx in1=0x%llx out%d",
-					 b->desc, b->ctx.in[k][0], b->ctx.in[k][1], j);
+				snprintf(buf, sizeof(buf), "%s: %s%sin0=0x%llx in1=0x%llx out%d",
+					 b->desc, b->note[k], b->note[k][0] ? " " : "",
+					 b->ctx.in[k][0], b->ctx.in[k][1], j);
 				ASSERT_EQ(b->ctx.out[k][j], b->exp[k][j], buf);
 			}
 		}
@@ -124,10 +127,23 @@ static int batch_case(struct batch *b, int rc, __u64 in0, __u64 in1)
 	b->ctx.in[k][0] = in0;
 	b->ctx.in[k][1] = in1;
 	b->nr_out[k] = 0;
+	b->note[k][0] = 0;
 	EMIT(b, BPF_LDX_MEM(BPF_DW, rc, BPF_REG_10, CTX_SPILL));
 	return k;
 }
 
+/* Name the case in its failure message, where the operands alone do not say
+ * which one it was
+ */
+__printf(3, 4) static void batch_note(struct batch *b, int k, const char *fmt, ...)
+{
+	va_list ap;
+
+	va_start(ap, fmt);
+	vsnprintf(b->note[k], sizeof(b->note[k]), fmt, ap);
+	va_end(ap);
+}
+
 static void batch_expect(struct batch *b, int k, int j, __u64 val)
 {
 	b->exp[k][j] = val;
@@ -826,6 +842,53 @@ static void test_shifts(void)
 	batch_fini(&b);
 }
 
+/*
+ * The same counts across all pairs of operand registers. A JIT that keeps
+ * only some of the BPF registers in hardware registers reaches the shift
+ * through two different paths, and the masking has to be in both.
+ */
+static void shift_count_pairs(struct batch *b, int op, bool alu32)
+{
+	static const __s64 counts[] = { 32, 64, -1 };
+	int code = (alu32 ? BPF_ALU : BPF_ALU64) | op | BPF_X;
+	__u64 val = 0x0123456789abcdefULL;
+	int bits = alu32 ? 32 : 64;
+	int c, rd, rs, rc, k;
+
+	snprintf(b->desc, sizeof(b->desc), "alu%d_%s_x counts over register pairs",
+		 bits, alu_name(op));
+	for (c = 0; c < ARRAY_SIZE(counts); c++) {
+		__u64 cnt = alu32 ? (__u32)counts[c] : counts[c];
+		__u64 reg = val, self = cnt, res, same;
+
+		if (alu32) {
+			reg = op == BPF_ARSH ? (__u64)(__s32)reg : (__u32)reg;
+			self = op == BPF_ARSH ? (__u64)(__s32)self : (__u32)self;
+		}
+		alu_result(&res, reg, cnt & (bits - 1), op, 0);
+		/* With one register for both operands the count is the value */
+		alu_result(&same, self, cnt & (bits - 1), op, 0);
+		if (alu32) {
+			res = (__u32)res;
+			same = (__u32)same;
+		}
+		for (rd = BPF_REG_0; rd <= BPF_REG_9; rd++) {
+			for (rs = BPF_REG_0; rs <= BPF_REG_9; rs++) {
+				rc = scratch_reg(rd, rs);
+				k = batch_case(b, rc, rd == rs ? counts[c] : val, counts[c]);
+				batch_note(b, k, "r%d,r%d", rd, rs);
+				LD_IN(b, k, 0, rc, rd);
+				if (rs != rd)
+					LD_IN(b, k, 1, rc, rs);
+				EMIT(b, BPF_RAW_INSN(code, rd, rs, 0, 0));
+				ST_OUT(b, k, 0, rc, rd);
+				batch_expect(b, k, 0, rd == rs ? same : res);
+			}
+		}
+		batch_flush(b);
+	}
+}
+
 /*
  * Shifts by register with counts at and above the width and negative ones,
  * which the ISA masks by the width. Apart in a subtest of its own, as not
@@ -869,6 +932,7 @@ static void test_shift_counts(void)
 				}
 			}
 			batch_flush(&b);
+			shift_count_pairs(&b, op, f);
 		}
 	}
 	batch_fini(&b);
-- 
2.53.0

