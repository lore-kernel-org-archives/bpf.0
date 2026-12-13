Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797143234;
	b=vwpYNOQAFem9BSk50w5Vg6ykJok9e8MibY9kPlSDvvGaUz1w3VDylVEOOKnbeyF/84UV
	 9XAOQprezl66ByQzYD+OvTIJGWwwFs4BmLf6fmPuc47uCSI/bhZFOvz947CM/PqJ3ZoO9
	 MFR8jmnGi1Ea52mC5bdml4x8Ty4l0dPQU4ZzIaxmz+/yamWLrvHqIp45QCocWlRAgISo2
	 F0Q7DmOpllbuWdzAiKiL/ovbOp2qssksHSFVL1FE5mSOQOrI9qa1HYAX0f15s63bvCMBM
	 V8y6CgHJCVOUMh1hH5JOGW9l5TPeD7UvMaFigj+wT45RZNXFoyv+x3SQnw3jQ3fGUjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143234;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID;
	bh=QbKsGqSmi+nxFpVEzeM5x3bhFlNBON0nK2AwFq6mtgQ=;
	b=Y9X4NM7QXr6Yxn9amUZmjICt0OK/b7Xf/FCeoJ8eKl9w2mfOXbFJk5vylvuMDCU+IPu3
	 R1mlcaQzuC86UjsRuY5euaBfgxTY5rgj5hcdI7NFfEnhEHAD01fBHZFpTzjvHWbBGNfL2
	 lZ1jDfMUYkbIehKD2ncwpv6RUfG4JRfak3+CItYlPKpWlv+u4jLsXRKWqz5ep7PH2WBiV
	 EAwhHOOmynLE9+FSH0IMsYC0vgA2UQYCCWCvV4+dgL8TJ1vg+1GPdIAf+UGfIaqiPyzsm
	 LCm03ERy5OlErij38drWh29nM9Wj2JSV6W/e2OeHKxBKErgevPKlaMow6TYXUe7EZFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=3rL9zicS;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=FBnNY7kn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD38606A31D;
	Sun, 13 Dec 2026 06:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=3rL9zicS;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=FBnNY7kn
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD6Dfjn4141029;
	Sun, 13 Dec 2026 06:26:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=corp-2026-11-19; bh=QbKsGqSmi+nxFpVE
	zeM5x3bhFlNBON0nK2AwFq6mtgQ=; b=3rL9zicSZjEJIiRtcP5Hs4K88/P7nYKd
	k3FBnh0EXp4+BY+hPqMIrucenPNgtXG2Q85xA2ic7+dwGDhKPpwdvMSJXLyWwfAY
	H/NccyDLfmTRlepWoBfW5QsW7pfahyntiNaN/4Gb73KnGOI3o8+BKOeXXXxxicX+
	T50O9G0X0Janv2Ah/rkc0WcFeqgrXiUC2RnZxVAuFwSCfZSxCx2Zs9eCrF8K3Sxr
	JBJCjNco8Dnak3yhYDp70PrWGjo20x77KzYBLioIWVxazm8cOZYOgns9X6Pu/1pY
	mFs4S9wLxh+B6C56krSrAclvb1Q6CnVjrC8+JEFWU8rOQ8CbUp9f1w==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyet0gjf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sun, 13 Dec 2026 06:26:41 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD3qN6G3016660;
	Sun, 13 Dec 2026 06:26:40 GMT
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010012.outbound.protection.outlook.com [52.101.201.12])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jhdq9q6fs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sun, 13 Dec 2026 06:26:40 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mlWcwI83uKwCNGeHFmP4+M5l71w5G7qT0fYjqxGIcw1NxsaKv0X8LW31qxFerRYPTkrezwg7GpNkh2yYbGybtDRVjWLni+ALn/tlc4GZ9DXmoLekbqqs97olrN/Nl3uFfZYoh2iezPO7DOfObDwwGv4gNIY/Itx25iQCj8Yp/B/QI9EXvdAx6rsVYG8p4Chhb6gsqlI7XlgqQgk7ZZdUFWhUSLVpaU/2xWbWhiCbb4ElkSpi6RX3HHaVBe6gfCPO/dQwXtycDyrM1JLDXDynnIYcGlhS/t7ibYROSLNgbR5x0AdzO1Nq+lfcs3s/eCrA+n3NzdWY8ADdZXr8Y0/hiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QbKsGqSmi+nxFpVEzeM5x3bhFlNBON0nK2AwFq6mtgQ=;
 b=j/anCUyPLW59KQX8lLG/2eMs6xN0QVQx9sWVEqhqCjfZZQ7CzIWYfK0DkYsFQpnFh0aFnGT5oC1YpbibMf4ZkvPlr/nZCpYeQbg3Nq43rDW6OpV1QgDf0AiQzRtGJMsBcwxThOxNorxNgHms/WFh9Fk6k/DfeMpG14mICn/OYXJvLD4wSMHbw735/SXz4IMTWABKoWrOtE/VpHULaiSyG8w9QR36m8W3WElJMlCYA3WDlJfl6ttJD8r+/tzhkwYAEfw+xhr4RLxxaJK3+NX4dovLbn2uoDY0hhP6M8d6XVNzG2CRx6ILKAP9NqirmZUYvwVY5ndZ1dzDqy5XO6ogQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QbKsGqSmi+nxFpVEzeM5x3bhFlNBON0nK2AwFq6mtgQ=;
 b=FBnNY7knyy9SrdQTBQ5u4grYxBrOm7Dg7GSU3rG+t3g7P+9xxjQsPyf9tiE6Sj8oFrd67DAdvPbwzzwnnn+vG6mJtasQYbX7gvJ8pqgqVLFiKJlrFu+GyInZs3YhNpaWNlQF24TqL9OJCB4GKaG0W84hhSjBKF/QL53YKHIcvAY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by BLAPR10MB4850.namprd10.prod.outlook.com (2603:10b6:208:324::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 06:26:38 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 06:26:38 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-kselftest@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andrii Nakryiko <andrii@kernel.org>, Alan Maguire <almagui@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Martin KaFai Lau <martin.lau@linux.dev>, Shuah Khan <shuah@kernel.org>,
        Song Liu <song@kernel.org>,
        Stephen Brennan <stephen.s.brennan@oracle.com>,
        Yonghong Song <yonghong.song@linux.dev>,
        Nicolas Schier <nsc@kernel.org>, Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH v2] bpf: rename sysfs BTF .inline to .extra
Date: Sat, 12 Dec 2026 22:26:33 -0800
Message-ID: <20261213062634.1865373-1-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH7P221CA0040.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:33c::24) To SN6PR10MB2557.namprd10.prod.outlook.com
 (2603:10b6:805:3f::22)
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|BLAPR10MB4850:EE_
X-MS-Office365-Filtering-Correlation-Id: b6f867a2-af8a-42e2-fc1f-08df58e20a8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|18002099003|10067099003|261026121527099003|261022075727099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261009223027099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	kgZJLCdBfDQHswTUNVahUudQeidL4DcM86/owetlVUE12/3G5wtquBQ+/J6rIwwd6KWRcdcXl7qUlnxXxPN7HJUNQpIymC8ntVAIQ5ZBfMyNSbCuv5yBiYrTe/hZv0OdEwmPU5XX4kHx020i2jAB9wgn06bG5ei5pIEiAqOzEtdBuT4ebGCajWtZK1IP2Qj0O7Xv+cMKgINpt1XNko+fm9AfIKSQuGZZ2pGO3oCH8Z9ePnL4KSQ/g/9iQx0ny8B0NPDNru653l97EdWgQ3FKaub0fmxsxRt+M27imZ+mnLvK+ZHdiQr+7naGINGK/WBDNgk/SVPTFHEezegNa9LmfPwxbSmf6w19xfpyJmeN8GJd3b88eGCR26QWfNwsjgyqzK5zMJexhNsPk4KFfEwKr0NBF1fG6zPw/NJWOC/R9SGpM/Bny+CzpmNCh0otvS0tIoICvsF+gYuMs+tUOEG1anzWujNMoYteDLYaDtvJwAXIYe3+Ggb8O7k3vHrYcUmBKLWDu83FJ4f5zUG80INWu2NJ945cgFoxhKq+1x1YzgNiukoHw4omMwWibRC09Y889RvItWp4y1azesTJyfgVDiNivGurLJTXgMOn+gQJcGk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(18002099003)(10067099003)(261026121527099003)(261022075727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?H6BLfzLW8oBETx/m9VgopO69gHjcAW/zr97PEwFIvf4A/HvzHnmlO8+b43F2?=
 =?us-ascii?Q?1SszMJG3Rcaw4qhxaEcAdODoDMXBZ1f6TYSJabFkltJ4Yi7h9kZBER2W8Mtb?=
 =?us-ascii?Q?dnDiDl6MvrA2DdZFO9CuDA+bty6SD2Y/GkbRR3a6RW4Z6Zi9UPCVqdQlNxYE?=
 =?us-ascii?Q?i43wMtlz7/g6jnFJJNCzEjiJgVFpfYBdsDSyky6WdYny9QagEQV7FHQTHK59?=
 =?us-ascii?Q?GV+lJ/ISRuhddAfDPvRiWQVJwK7sdycMOzq/uNOkjtsFhYCDbsxaiuOxiglt?=
 =?us-ascii?Q?1axXu7xK81ZHGS+NJzgRkVUJmG5m39ly1w1E4jFQD9sR497vNxh71quVbQ/Q?=
 =?us-ascii?Q?gE+BP6VCj9zYvXs9Ss/212XejiEtTMAo+LSoqC1cjjqBnQ/PlK4spIve596Z?=
 =?us-ascii?Q?ayV9yx12OfS5PNStApgJb23+5SICucnQEmSGkpauEdXVXopQADk5sBy2ikS3?=
 =?us-ascii?Q?gLkgaLetjDl+mosPqw1bz5Qcbq6B5tdZubC1awvB8qwiaa0KpKhgOOusbdpt?=
 =?us-ascii?Q?1efQmyw3RhDcZOyP+E8OAt9ZGtMjreujjIZYQRvD+XEf99jb7vZYB7ZrKpVV?=
 =?us-ascii?Q?17LoTYy5gBN4Xfinl07n6BH9MJxRnqkNIiLDlTRoYIXIDycxEOkoM4azuChF?=
 =?us-ascii?Q?ZPgTali5hvRxvhL240kAkgRk+OSyH2qdx1FGfF1Xm1hZwoYimAcLcq4ifVCA?=
 =?us-ascii?Q?ZDPrX+FmskskFMGfGQ4US4x2Vrbpw/rg99BFn4rpQ2r3PXFQYtK3K2+1R3q/?=
 =?us-ascii?Q?KCHKdJmWOO/PqvfATomZvqD8fEgfwjJMlKjlqSP6DIRwUHAkEzak/V1jiCZd?=
 =?us-ascii?Q?1EJRN1zYIB7jIXJ46BZJTu5NG3H5YywIrlurjG0FuG+fb5DXzBDIdsAvpAVV?=
 =?us-ascii?Q?Cq4Fe4HWe3W/AZKO16sV6Zf7CS3gOmHhE7Lo+sHzuBA5mOo6gUPtugPwuomY?=
 =?us-ascii?Q?wB7IJejCPNniriH2JkVWOypL8uNe08J2IgFgChMWVpgLqw/ml5Yjd8AVPAdg?=
 =?us-ascii?Q?K5lUM27aUI79IjCBcLk2mV4oYD/lJB5Gf8+H/wabJQBOpgthtSeBbvN4tPJC?=
 =?us-ascii?Q?Q2w5cLWIj4UkTa2O1pufhWW32OWxLbAWezAiSwAgO/eqkSi7KacDv8ETX2Ae?=
 =?us-ascii?Q?tttI5B3WZMqOCpSmvU6/MLIxfz54UoZvu5joxQQyfGqOf2nBwH6F5txz5QS9?=
 =?us-ascii?Q?x1y0F4BDuMFd5pL9/3zSMSKE5259rqpFAZdTOtiBy4bVlhT8TJZo+VrVTyI6?=
 =?us-ascii?Q?gGuMFIpm5sF3czN9PO5jPWrl3YSLqYJkHHOTcsUj6mU7k8zw/KjB45oB87FJ?=
 =?us-ascii?Q?s5WimsUs9eU3+XOaSGQjiSc/nZ+1uK4KK0VKF5FYsPls12H/t4iuIyLqODUr?=
 =?us-ascii?Q?E0hooNXHWOYerY4JcNQRWN9UBZnKEZxUW+2aEDbWoAOngoAHPiyg9WnH0tZw?=
 =?us-ascii?Q?J3a83xt8ZWCkykr4pZ0dSNO3wwlNP0/kMqLxWUt6OeG7lJocnfkkGI+lAbcH?=
 =?us-ascii?Q?8JcMFkRv4E5QUCluhZ40AV0PX+gdjl/BkwE0CUa5SiRJ4hs6v9QI1m2lz9wi?=
 =?us-ascii?Q?+2hCcGZ74KGr7EmLC6Y4gfV7Rg1Xoy78F9PK78ejxJVH9b7vKRvA4PQLSTDq?=
 =?us-ascii?Q?3nIyNNVpI2/hL4NdLYoHGe0+wYD8WUNO3lFEKEZrBUXvkKuBo8ph0iLQq2Fc?=
 =?us-ascii?Q?XXeTsq98nDBDBARQVrszY3oxWs9Heg8ue0EVfe7avgAqLCr1hX4IXUCcu+V3?=
 =?us-ascii?Q?rxPCfYHTFw97eC3tfs/Ai+LWVfx/FDw=3D?=
X-Exchange-RoutingPolicyChecked:
	cbTRkaj61rhhDukPW/OybomEV6oaMHP6B2corJDbaPDVeUQT1/oivFstR0jgQlP035iA1s2MB29nzyMJiIlTI5hemwXGLIlldEGDhidMPcHwiq/qXg3sFWEWoc+q3efChr3iFWM/qybRwB3p902p0VKncfqfJPJQqut6gnVjmCYmP0c3X808ItmJOtRpbc8SnYIpEmPthc+1prY3T+SJC1Y43/qZRgizkzh3udlh47AcOOHOuaWADmScHKMVxnq//0Y/dErYaHyS5XQXb4sU3ZNaFKeaIvzDx2LoxueOVhkTUoPvtwSmPTtplv2Q0a6H7oj0KRYOfySzaGyLrevMKA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	wDgOReilPQNJWEpEKbsf6OllZUfX0Tj/8hTsKEfRCnrH5Z7WWz+sR2zJ0qzzN55XRw/lGHZTjlmeGDWjO7hkEHym7bxJR/2OPGAEOoa/tJjPVerYVnhR3y+SpKdwzOOWrfmlYSH/hwk8ogub53W7RDFjB3fuZfMojCsPWgY6RTHKCPwM8seDGbqsej8e1vDyP5dFhFCfuaFX5OOX4Wqr+nPO4kOFa8M6aTBVezn84ZKXXJjpGQQppUB7cVM1E2xPtp3ypDrnfeGPtk52sh+UTbDLhxbQn3oRWOB+C9Em/a4cY5wnL3Uy6Z1pZ6CUQeGuxt0BQ2KIy1SQAthbstdYFlKzM0aTSP99O9ZVeMcNl0BPHXH1XnjXh7dspjwfDuiuBjZDS4AkQhgX/b2fwCtVpyG3KOSimumgcb5M3GyxNCAPpUbXzQHm/i5zM3YLhdjXp6LFRRbuJq4EF2l5HaXSyxRBVX2N1yLkAGAxi3URSgg479CrVKZzwBXrk89Ngn3erqR7s9n7sp5iPlbNjnM+wlSH7z/52NixSbS3Hecsttry7fYxRbaSaCoX6zgZ52pa7JnHG/u0LKyGV5lLDqmdLnXaGedP5fvRW/FbgL7DuKg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6f867a2-af8a-42e2-fc1f-08df58e20a8d
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 06:26:37.9217
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c+ASUUsOnq3z7uGUAUEkew/iefnuBdbuyS8CToLMxrg7753/9vjWzThjE3kmnY7ks0rZJGpHV79/bSLrspEM3XamBTJFMbcffSH7U4C1cb0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB4850
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 adultscore=0 lowpriorityscore=0 suspectscore=0 mlxlogscore=999 phishscore=0
 bulkscore=0 malwarescore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612130025
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAyNSBTYWx0ZWRfX8EcSkziwKlP1
 bZ6IkaoZJ/nzavuBLAPWuDxi5AbEnFHKN6/xJ0y8h11O/W0eJ/0LnPzxI+fxB26Z6hXyzW9q/C9
 yTBKlUOTkG1jIPCjxx+Vd4E12ml++CipyCOmJT0ssov1j5i6Wb4CgR1YB1gTQIdG1U0QP4uCXpo
 33L6AyNZT7dVQIG9zAJh6So+S7P5NYSwUe0MLFiaULD/lUDzSgcrIZrxubTj3HvOOWjccI/IZTE
 JD4EdF3htVhzg2+TgX/lyM2tGmh22uoDQ/chH6IeQeikfJIzFd5yWhiAefn2RyiyuZiVCePX7OZ
 2YRBvWQn1zgHGOs2RB4nyXcjuJsLf/0WZtgJ0TbDGG5xkU+2bMRqIn8/keoay0v8gGAbMub2HYu
 XyUYiRdL76vrZsjSZDv0AbII9vSqvhKqarj2LS1gcUNoH8z63wI+R0VI/9Mo8rJr3K2uh80y9Kw
 5WKM3otFC2py2ftQiXg==
X-Authority-Analysis: v=2.4 cv=LKLz05W9 c=1 sm=1 tr=0 ts=6b1e3aa1 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=3I1J8UUJPc9JN9BFgKH3:22 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=yPCof4ZbAAAA:8
 a=T3KctvQ79spY1BmleqUA:9 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-ORIG-GUID: 53IXCaevsb22ZlbDZ2CUX2enJf-lUn_s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAyNSBTYWx0ZWRfX2NiOUW/9COEJ
 VYZGpYPdxvOue4i47oU3bJRQjW791CA0CzhyhCE0NE6NyUfK7YZtL0MnZeuYpqIlhebzkPDVi8L
 bTxzIVpxl/4PGdeGqbktknS9k3pbxMhvFboofsKtljG1AbU+/Wza
X-Proofpoint-GUID: 53IXCaevsb22ZlbDZ2CUX2enJf-lUn_s

The ".inline" BTF may soon contain more data than just inline function
call sites, so its name should not be so narrow. Rename the sysfs files
before v7.4 so the userspace interface won't need to change. The rest of
the renames (kernel config, linked filenames, variable names, etc) will
be done in bpf-next.

Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
---

Hi Alexei,

Here is v2 of the rename with just the bare minimum: renaming the sysfs
files from .inline to .extra, no kconfigs. I've done the normal build &
boot testing for all three configs, and ran bpf CI:
https://github.com/kernel-patches/bpf/pull/15313
Hope this will be sufficient, and sorry for this being close to the wire.

v1: https://lore.kernel.org/bpf/20261211184657.924216-1-stephen.s.brennan@oracle.com/

Thanks,
Stephen

 kernel/bpf/btf.c                                    | 6 +++---
 kernel/bpf/btf_vmlinux_inline.c                     | 2 +-
 lib/Kconfig.debug                                   | 2 +-
 tools/testing/selftests/bpf/prog_tests/btf_inline.c | 2 +-
 tools/testing/selftests/bpf/prog_tests/btf_sysfs.c  | 2 +-
 5 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 23e8977164e79..4e5a31d83fe2e 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -9418,7 +9418,7 @@ static void btf_vmlinux_inline_lazy_init(void)
 		pr_warn("invalid vmlinux inline BTF link\n");
 		return;
 	}
-	vmlinux_inline_attr = sysfs_btf_add("vmlinux.inline", NULL,
+	vmlinux_inline_attr = sysfs_btf_add("vmlinux.extra", NULL,
 					    vmlinux_inline_link->btf_size, true,
 					    vmlinux_inline_link->module_name);
 	if (IS_ERR(vmlinux_inline_attr)) {
@@ -9546,9 +9546,9 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 		btf_mod->sysfs_attr = attr;
 
 		if (relocated_inline_data) {
-			char name[MODULE_NAME_LEN + sizeof(".inline")];
+			char name[MODULE_NAME_LEN + sizeof(".extra")];
 
-			snprintf(name, sizeof(name), "%s.inline", mod->name);
+			snprintf(name, sizeof(name), "%s.extra", mod->name);
 			attr = sysfs_btf_add(name, relocated_inline_data,
 					     inline_data_size, false, NULL);
 			if (IS_ERR(attr)) {
diff --git a/kernel/bpf/btf_vmlinux_inline.c b/kernel/bpf/btf_vmlinux_inline.c
index d5c599d9f7295..d795ce3d9cb63 100644
--- a/kernel/bpf/btf_vmlinux_inline.c
+++ b/kernel/bpf/btf_vmlinux_inline.c
@@ -19,7 +19,7 @@ static int __init btf_vmlinux_inline_init(void)
 	size_t data_size = __stop_BTF_inline - __start_BTF_inline;
 
 	if (data_size)
-		sysfs_btf_add("vmlinux.inline", __start_BTF_inline, data_size, true, NULL);
+		sysfs_btf_add("vmlinux.extra", __start_BTF_inline, data_size, true, NULL);
 #endif
 	return 0;
 }
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a6..71ac7d226a529 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -446,7 +446,7 @@ config DEBUG_INFO_BTF_INLINE
 	help
 	  Generate information about inline sites in .BTF.inline sections.
 	  These sections contain split BTF relative to the kernel or module BTF
-	  and are made available in /sys/kernel/btf with a ".inline" suffix.
+	  and are made available in /sys/kernel/btf with a ".extra" suffix.
 	  The information describes inline locations and how to retrieve their
 	  associated parameters.
 
diff --git a/tools/testing/selftests/bpf/prog_tests/btf_inline.c b/tools/testing/selftests/bpf/prog_tests/btf_inline.c
index e630e5f0f5fa5..aa274fe3a7dcb 100644
--- a/tools/testing/selftests/bpf/prog_tests/btf_inline.c
+++ b/tools/testing/selftests/bpf/prog_tests/btf_inline.c
@@ -6,7 +6,7 @@
 #include <bpf/libbpf.h>
 
 #define BTF_SYSFS_DIR		"/sys/kernel/btf"
-#define BTF_INLINE_SUFFIX	".inline"
+#define BTF_INLINE_SUFFIX	".extra"
 
 /*
  * For a specific inline site, verify we have the right function,
diff --git a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
index 3fde8598189f4..76834fa31e188 100644
--- a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
+++ b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
@@ -11,7 +11,7 @@
 #include <unistd.h>
 
 #define BTF_SYSFS_DIR		"/sys/kernel/btf"
-#define BTF_INLINE_SUFFIX	".inline"
+#define BTF_INLINE_SUFFIX	".extra"
 
 static void test_btf_mmap_sysfs(const char *path, struct btf *base)
 {
-- 
2.52.0

