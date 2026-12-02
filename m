Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.117
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796249895;
	b=U3CbeLKSf6AzUSgwOk5HLkwElgb78NpftmLYjz2cF8M7RKguk3gTqw/4fFuM9TnN6fS/
	 oWvULMyZWsmpcoHAlW+k+4TEg88myuTgd75Gqb2gbGwcK4B6okE3LmYrVfixJm0csUpvz
	 1kBKR6MXwfd/3dvUpBpG7mqO5a8yVx1BsSY3YSud3EfOYhfNp+6cfDeaWMUTWu2xDtvwh
	 hmqkx217fEQlV8xXGPFH+aIjo9N9UkePA6GS0GOBihYYrMplS7p+jXZvzh6BIG3ksrp8G
	 nt3Mq3FMTX+iE3lxljAvyvfjFsiIn3GC9rHhqJV8IA5aG01+HscjI5SD/T2Y9m6Edcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249895;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=cnki8Jl2Lo3JMQimOAQURG5jlhUw08bso1zm8qhv91M=;
	b=KSv8FRL2UKLaysCpn1KCMDR6eAijxklrxTPEUkfJJKI1M3wHzI1/gQygH6OtfjuEKZcW
	 eMUpd0NIM+XGYm4aHWVogWWlnuu55IZW4sVnxKx9WyZej4sGzQRoiE3e39DFP9NNf22ZC
	 MDbx2xhfPTyLvT+E/SUWQ1nTCKrqIlVxnxgWAVtF1wuEnvJZFsCqEKnMY3RNv6Pt3COTt
	 3uB+THbfRDbS5MUWYsH/8IQup0aGpNQl2S/CsEUSKdQPr9NL38n4x/C6Hfi1lkwLBn6uD
	 pwEeHYw27m6hYA5VLF++uC/6Qkimghb0HKPQKBLN7NUDp8cOLsMp3uSOZg/J0buGqgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=yacoub.de;
	spf=pass smtp.mailfrom=yacoub.de;
	dkim=pass header.d=yacoub.de header.i=@yacoub.de header.a=rsa-sha256 header.s=selector1 header.b=cn6wvS+0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.117
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11023117.outbound.protection.outlook.com [52.101.72.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B75606A32F
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 22:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B75606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yacoub.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yacoub.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yacoub.de header.i=@yacoub.de header.a=rsa-sha256 header.s=selector1 header.b=cn6wvS+0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LslZtXews6sKyNPyQLTHeEjhRVWFlhgDa8qncO/u56EHfj+Atai/75nKI89nuJaLf4VYjljCaoJZmhfJ5Dm8D5g6R5+9Fu4bkxKJaIlZLXhM/pZN11vESGxcPQu3lyrMIHo698NZ/Up/i4gOww4o7s+3TnlklFeP+hvcm853Oi1xGVvvmo0dS5l5Um21MFbmhrdk9l0/pkha5zIDbbG5JmsrCMRoxivcMk0TFgTquKIvMdW1uQ46bPdlb4RI42709D0FNzcDKlKlE4XCIVA+ZjmITOws3q+OGeVwxkbP9vRWZE/hYVdX6NEiUbiE8xYtgk0OSdu6tXoQl99XrJbUew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cnki8Jl2Lo3JMQimOAQURG5jlhUw08bso1zm8qhv91M=;
 b=Um6yUdhOEdrtvGWnttZC8edUZYSQe5zEst/O8cVwCVuTs0rCmxlq9OmUm1/zFAMW7k35zCQ9yqlE8r/kbdQ4tl5dekBr5FA9HdMUDKQTwBC3JBBVwWzcmlP+/cd5aqMglQVaoFDW6rWVQ87T1UkJGIpXEhwN7JmPjgkxp185r8iuZPW87UmT1Gk9hTZV99medxVOd1M+qezzULkEsqHMt3agHYpw32v1allYWnRjHFaxbpGWjFLL4Vp3fKjhhqAG6DFe++VOxVI44U0pFgO3JCS3KpOPKb7UvFkW0+ydseJBMGRJvur+slWkBBfotfD/S4G333yYaD1kv7qKJIEGdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=yacoub.de; dmarc=pass action=none header.from=yacoub.de;
 dkim=pass header.d=yacoub.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yacoub.de;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cnki8Jl2Lo3JMQimOAQURG5jlhUw08bso1zm8qhv91M=;
 b=cn6wvS+0OoBEZU5uz0LvVGem3G/ZacydkH1gc0T4/BCWYdm2KLMKrr158f5THU3qXkSnwoMEYs/Uv+e1bQecX8Y5f8FgH3+YWHYVDNh/M7P46rYjZZP8d/7eLxVr5VenYv8+U8FkBgSdCYOZssSBS47Ees5mihFGuP4gj4L+w4cIOTH3w87wWc8OMtYvvGJ44I/FPg49xGz600obfvi45tCBG12BHzE8bgMxIFGmiXMTmlc5D0+ltgeSXre3sBdAhzRjoGoF69IuTzNSH2pMNXDhfCzbR0f14uifJFXUOjkHXQfX0S97Ml9zm3Cc2NlDFA2lkmazQAtWBoWw9AS9Dw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=yacoub.de;
Received: from MRWPR04MB12069.eurprd04.prod.outlook.com (2603:10a6:501:99::13)
 by PAXPR04MB8141.eurprd04.prod.outlook.com (2603:10a6:102:1bf::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:18:09 +0000
Received: from MRWPR04MB12069.eurprd04.prod.outlook.com
 ([fe80::37b9:4b72:7864:5809]) by MRWPR04MB12069.eurprd04.prod.outlook.com
 ([fe80::37b9:4b72:7864:5809%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:18:09 +0000
From: Ramin Moussavi <ramin.moussavi@yacoub.de>
To: bpf@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Dave Thaler <dthaler1968@googlemail.com>
Subject: [PATCH bpf-next 0/1] selftests/bpf: cover shift counts over all operand register pairs
Date: Wed,  2 Dec 2026 23:18:00 +0100
Message-ID: <20261202221801.3863568-1-ramin.moussavi@yacoub.de>
X-Mailer: git-send-email 2.53.0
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
X-MS-Office365-Filtering-Correlation-Id: e70dfe77-87d8-4062-1cdb-08df50c22563
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|260925021311599003|56012099006|260925022911599003|260925021911599003|261028144727099003|261022075727099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003|261026140227099003|261021123027099003|10067099003|261009223027099003|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	cxKy1Jc7FqDsfLGkDspJ+15yZsQIDOQmw3zsPfdclLlFk88EK0ksBxv7WnKzktPfauoectXcwzJCKJjrEXNZ2JKEoM1OWil19DGD6Sn2JvTD92S3z3kJK6AtMMv/NlXeHKhZnEIjzPZg8D6ljTKWNItQ2w000rl04+T/8KD3m9hQ++GsT1GYqB02+KvvRSbscI6Cndswc5S+tmwgtNVqnOdYR83HCiDmM3gHgh7JIOM4FEKC/XIXdoYTZedB/xyrG9Oa1Vj9/2VM7HUAWKETM0L3AKGBhhzUN/rAi/govsrLE/u1+Fgt8CaW0cymwHdj6jqEz3nOqMXJI3pgVhczk40YAofe+yFY2BK8fIexn65Pa2+SPfNDqTaHwHnBQsR246bBW6PzNJ/2ai0eMcK48UmWc99GPVO8OCvyyVl4K29d9k2H0X/EuhZHab5u9rlInfm8X5zaktaxL8HGvDZ2BpjV6Doz/SygPBYDohPdYHXwNnWxNwnFd6uKzmY9DaPQYnkBykkOKBTL0uJLblsi9AKMHBatKJU1Gigu2jJ4scd98IriZqb9iPTPq84E7j4hs8w+yEI70NGQ3FA2GRukAFsR1QfRyM1UmUG2oz3OKnwnqez0TqwlARldOEP7qmu8Z7H2btc3a2l9dAXecK+vNNTyteaXH77SZYLebg/tPU0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MRWPR04MB12069.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(260925021311599003)(56012099006)(260925022911599003)(260925021911599003)(261028144727099003)(261022075727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261021123027099003)(10067099003)(261009223027099003)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5BGvDVpgjCCiKjVyi6VsK6ohLYHpzpCPeeDOho8jvJTdI6WBJcqSN7b0gEXC?=
 =?us-ascii?Q?9ShyqxbCfPpTnWDwqyW+9v30mYRCZO1HTpYC9p+Hj4ZqF+CnJUXvWI+mlt2J?=
 =?us-ascii?Q?719nuMAKvqJKLm2MCv4h0ureE1okSDtX2jHWpOZQXdNsgULFX1Ip9Dgucgie?=
 =?us-ascii?Q?Iy+jIU7fGKYh9CtEqbxcVnZgEIbW2VP5COrrTLxJ9iHrBVvr5QHlt6fGzKVq?=
 =?us-ascii?Q?1to+32Ga0n5SHrIdmnzy5LJeRhBRY9XUI4X5hhLIHFLMdPrjH2Awwnq79eJo?=
 =?us-ascii?Q?4HLUSlHlxyvJcULWcI0uNZO1kBbqTI83GtCUi5qyRVgl5h5Ud1IyLEGyF/Xq?=
 =?us-ascii?Q?QN5yKvZhJ45HlKj7ITja2QQfylhT23dKlD6p8DQGY77/Lpa/QApYLe5CBTNL?=
 =?us-ascii?Q?/GVc5d6VthF9SnAiESRIK6x642YVhDcswU5VED4sOg6wuxo8ruIX4+2GsMGb?=
 =?us-ascii?Q?DIHpoDZkrL7xb6T/ITfJWHsdoCGhRRmWiiW6jk4i4DS9wXbqdU/EYxF2bNMC?=
 =?us-ascii?Q?w23gAs5RB+pv4nraXM+kDbda7S0Ux5FY6DohlYFDDiQBLqy9nIVp40TbcvmH?=
 =?us-ascii?Q?CiHKxBWM1S2fTjAwMTfvDQIYgyUQkNzv2iWyTNhZJOAupsbOuy9/DuWCOAFx?=
 =?us-ascii?Q?I6bdf0RoGcFlqjlVjHTEeGi9lcFcyLo6Gc/+fB/Igj7zceb2TWgTAO7lcCv3?=
 =?us-ascii?Q?jVVNNPVTZdHAsPEqGNNh4i57u96tHEU0xxZB9yFpJiekFGCEwDDrg4IQUFLQ?=
 =?us-ascii?Q?oWIDT+b3I+5mxognPVooSS8pXBEwZJp0RM8QWi7PUip5feT5y2OCHAq0t11M?=
 =?us-ascii?Q?5CBgI0k55wk9yKu3VnqmrPPvUH4lI0abNAGzZd9Fk9fNSnjHsznh5ZSToCS+?=
 =?us-ascii?Q?F4qqYNdZL1AfW7CZfgl7UsWTaYunENuRMI0voxqheAH2SgANxB0f0U2GW/G/?=
 =?us-ascii?Q?47Qyn6FJ6ngPvqFajp1n4LDI2N2eC9Kfq+kqJWNoRAs3mn3UWsiwpHF5DclT?=
 =?us-ascii?Q?1EmqxkjI18r9EWx4IaIHIx4TJxNQS0vLxcYEfsL1DtGz7wLeBJ5iC0HRzy3d?=
 =?us-ascii?Q?NDmLve6UzPjojhURo6DjgoG+6ugAzIVMqmKDooz/hrLeiGoopPrClMvN1OdO?=
 =?us-ascii?Q?sb9cNV6a2CX5fbckmwJLOP/FZXqxL8dhK5AbClg1tanHho5iv/kmRA5cR+7o?=
 =?us-ascii?Q?MNgEUie8HWP/EsPDawaFwq1noj75M2lKOoIYqTvfCgl1IyICV2BAZkcOcD9I?=
 =?us-ascii?Q?BcZDlH3lvCZd7UiEPotCQ9BkByHFERKLqZDSQ4HAXVvwD1FJlyrq5XAfCA/r?=
 =?us-ascii?Q?WTX4CjMaQcmURfN9IYNtZVrYKutdUrIo9z96bE81mQWBuEVZI0mX0vVoK15U?=
 =?us-ascii?Q?Fr38LGYOn/VdePeTQOSKt81pOzyPCpENdLs4Rs4rt0DaXO4HNduY6CpXDCWK?=
 =?us-ascii?Q?zDi0EloDV4DqgNl9/Z2Pxmn+ehecHXr705Z79DCqt7xuFPzlllchtqNvi9mw?=
 =?us-ascii?Q?MoM/39L1e2j7J8JkYPqzX9VDDR2qyvaX+Nw02JMVxuh1bt/LcR27gvRwdtpp?=
 =?us-ascii?Q?ENeKH0FZ5tWhinLHkIIh1O7NkmfxYibsdZOctj+dHxWl4oxWlz2x2Srsl8tb?=
 =?us-ascii?Q?xZeNN+thMZubhUU9/CKsmPezER8QuRiWmPS2mr3VE+WuLJ3VuPkD6DYfDm6Z?=
 =?us-ascii?Q?HYUHv2k96EMn5yv/2WGm4W7L/XELNnHDqO0hoYZNg99tcLgFJOa3tiytDh6+?=
 =?us-ascii?Q?Czi8AkyQbkntpo+1UIRUKKotn4dxLJw=3D?=
X-OriginatorOrg: yacoub.de
X-MS-Exchange-CrossTenant-Network-Message-Id: e70dfe77-87d8-4062-1cdb-08df50c22563
X-MS-Exchange-CrossTenant-AuthSource: MRWPR04MB12069.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:18:09.2318
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2e96c4fa-c0f0-4eed-b0b5-8f85f5e8376c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gYPZWfcVQWT+B0mKYZON8CyHuifjuOW9SvfM6hllgafucEW4frM9jBz0TbJrcu1sx2v/ikOE2fvC13b6OIMLi5dclA0+SF16sHFEoHSS4UI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8141

I measured what the 32-bit JITs do with a shift whose count comes from
a register, and the answer differs from the interpreter on four of the
six targets I could run.

Method: one small program per case, loaded as BPF_PROG_TYPE_SOCKET_FILTER
and run through BPF_PROG_TEST_RUN, twice per boot -- once with
/proc/sys/net/core/bpf_jit_enable at 0 and once at 1.  Same kernel, same
program text; everything that differs between the two passes is the JIT.
bpf-next at fcd1857c35ebe, under qemu.

Two parts of the tree say different things about a count beyond the
width, and the older one is the one the JITs follow.

kernel/bpf/verifier.c has carried "Shifts greater than 31 or 63 are
undefined.  This includes shifts by a negative number" since 2017; it
sits in is_safe_to_compute_dst_reg_range() today.  The ISA document
says the opposite, and says why it was changed: commit 8819495a754e7
("bpf, docs: Shift operations are defined to use a mask") added "Shift
operations use a mask of 0x3F (63) for 64-bit operations and 0x1F (31)
for 32-bit operations", with the reasoning "since otherwise shifting by
a value out of range (like negative) is undefined".  The interpreter
has done the masking all along, on every target I measured.

Neither side rejects such a program: the predicate returns false, the
caller marks the destination unknown, and the count reaching the shift
is whatever the register holds.

So either the 2023 definition is what a JIT owes, and four of the
targets below are wrong, or "undefined" still holds and the sentence in
the ISA document is the thing to fix.  The measurements are the same
under both readings.

  1) ALU64, count 64

        r6 = 0x0123456789abcdef
        r7 = 64
        r6 >>= r7

     64 & 63 == 0, so the value must come out unchanged.

        interpreter, everywhere 0x0123456789abcdef
        mips32, arc, powerpc32  0x0123456789abcdef
        x86-32, riscv32         0x0000000001234567   shifted by 32
        arm32                   0x0000000000000000

  2) ALU64, count -1

        r6 = 0xfedcba9876543210
        r7 = -1
        r6 s>>= r7

     -1 & 63 == 63, so all sign bits.

        interpreter, everywhere         0xffffffffffffffff
        mips32, arc, powerpc32, x86-32  0xffffffffffffffff
        riscv32                         0xfffffffffdb97530  shifted by 31
        arm32                           0xffffffff00000000

  3) ALU32, count 32

        r6 = 0x89abcdef
        r7 = 32
        w6 >>= w7               (and s>>=)

                                        >>=             s>>=
        interpreter, everywhere         0x89abcdef      0x89abcdef
        mips32, arc, x86-32, riscv32    0x89abcdef      0x89abcdef
        powerpc32, arm32                0x00000000      0xffffffff

What I think should change in jit_insns
======================================

The existing shift_counts subtest already runs counts beyond the width
-- 32, 33, 63, 64, 65, 127, -1, -3 and 2^32+3 -- so it catches the
plain masking failure on arm32, x86-32 and powerpc32 today.  What it
does not vary is the registers: the value is always r1 and the count is
always r2.  That hides two things.

Sweep the operand registers instead of fixing them.  Two reasons, and
the second one is the one that surprised me:

  a) Different pairs compile to different code, and the JITs do not
     agree on which.  arm32 keeps r0, r1 and r6 in hardware registers
     and spills the rest to a stack scratch area; x86-32 keeps every
     BPF register on the stack; powerpc32 keeps them all in registers.
     shift_counts puts the count in r2, so on arm32 it only ever
     exercises the spilled path, and nothing says whether the other one
     behaves the same.

  b) rd == rs is a case of its own, and on powerpc32 it is the only
     64-bit failure there is:

        powerpc32, alu64 >>= and s>>=, count -1
              rs: 0123456789
           rd 0: J.........
           rd 1: .J........
           ...
           rd 9: .........J

        (J = JIT differs from the interpreter, over all 100 pairs)

     Ten of a hundred for each of the two operations, exactly the
     diagonal -- every other 64-bit case on that target is correct.
     Both shifts are open coded in the destination registers, and both
     write the low word as the second of eight instructions:

        1  SUBFIC(_R0, src_reg, 32)
        2  SRW(dst_reg, src2_reg, src_reg)       <- writes dst_reg
        3  ADDI(tmp_reg, src_reg, 32)            <- reads src_reg
        ...
        7  SRW(dst_reg_h, src2_reg_h, src_reg)   <- reads src_reg

     src2_reg defaults to dst_reg, so with rd == rs that one register
     is value, count and destination at once.  Step 2 overwrites the
     count, and steps 3 and 7 read what is left.

     That this is an ordering mistake and not something the aliasing
     forces can be read off the same file: <<= is open coded the same
     way, but writes the low word last, after src_reg is read for the
     last time -- and it is correct for every pair.  arm32 and x86-32
     cannot have the problem at all, because they load the operands
     into scratch registers and write the destination back only at the
     end.

     A fixed r1/r2 reaches none of this.

A hundred pairs times three counts is still a small test.  The patch
below adds the sweep.  jit_insns/shift_counts is already red on arm32,
x86-32 and powerpc32 for part of the counts, so no green subtest turns
red -- the cases the sweep adds are failures in the JITs, not in the
test.  The probe used for the measurements is a single self-contained
C file with no libbpf dependency; happy to post it too.

Ramin Moussavi (1):
  selftests/bpf: Check shift counts across operand register pairs

 .../selftests/bpf/prog_tests/jit_insns.c      | 68 ++++++++++++++++++-
 1 file changed, 66 insertions(+), 2 deletions(-)


base-commit: fcd1857c35ebe058dde310cbe7d350682e008037
-- 
2.53.0

