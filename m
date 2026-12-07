Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651684;
	b=ZPTD5JHtyK2foqxiFAX021vq6gJG6OaMAVjrDe+NvD6/vDC/o676ZKOt+nYd9gM7l+Qp
	 nfJFc349gycQcIgSXoH+RZLg/bFBofZfKKsdLK5HXf2fIUQoi9zgZGiZgcFSzRK9KCX5v
	 5s6Ucxvh4WgPqAYjmE8ceU0idBT8edptW8SHOhuPPBmuTX0knAGhe1zI/XIkPBrOH/RDQ
	 bxjgS9fT30aJ9+WIbfywaOGo74LTXDHsFjboeJT6pe8Cr+SaoEBcMw2HFbLGWMF6YR4i9
	 d8z+kia4mTrMs82h1grCLKrc5/Ebsqvb/rAYeYZ2qqCkYWIYKlH5R3H5nz6WIHUrFnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651684;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=fPMHRBbxRyZfFLPkb9Xfxig4sh7u30jHot51DUdfnKQ=;
	b=DpQO+XAzpchrh1d0A40jFEN+mTBoUTTYpPMcx13E7sDAsS9VEWQGgAMQpdJhLTFIMMLH
	 3ALx7eyptsJNCGfPXrxjGT5ROOh1hH/nE3D+/i0qy5yXPWdOmhodsiYKoGiykqywtkOZ7
	 xinigw2L8K2uqXVQRQPvBszv6MbxrZBW4YpHd1u3r373SBHvSP0HcZBUIrIewKwA+ZE+w
	 q5jGBoKlsHZngsBqzd+wdDU5z2kc7CWOI9FcDCdjwQRqFcTXOhwswPods2PSNQJqLEtxb
	 TQJhPYE8jv9kpKvY7hYoS+ALuwIF0WMs3h05MSvDc/PU/ZYpZ/z/b0eB/8RQKJZHaWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JL7A0iKy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.48
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012048.outbound.protection.outlook.com [40.107.200.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F668606A31F;
	Mon,  7 Dec 2026 13:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F668606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JL7A0iKy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EBvcxhcDJEumsk+2zGFUPIKPUGdhe6bN2tq4k7fkqNDzhDPSLIQM3YU896a54bgj4KEV7r4+IcUrLT3DPzIDfCYAuERo/jo7NTaFy/XwZhmFnN5/Mb6L3057n/t7rSEbQwdSMbtrQmKgGAaHAxTAS+2clh6V5t++u7PpS+drX0/wMXQjqZ4s7ZrZ9LlToW+NOK1J5yqfWp84e9d6c/22PcfvUZq0s+gf3FweNO37LVfmejeEJak/AJf3gOnfWzX/5Q/LcUzHSgr4ETZoFW3Qn0tWwmtF/Kia6WJ5e1wA/s6A9bnuYwH5CG0673ml+gR70lWS+J6GPDV8pu92ROZR7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fPMHRBbxRyZfFLPkb9Xfxig4sh7u30jHot51DUdfnKQ=;
 b=LTjH2z8CEcGc0QyoksmZwYvaCuza7FMMeO/UFYavWL/0WOJkFUfAoem7co6vsPxjtaVgYLHyyPO6fH/tK+H+1gVBYlpXj4W0M1pvbHNAhcnPrPlrGKMC0VrAUmbKb1H79X/WIwUi1J9yPOnCtwzUCn1Ihdx+a+6R3kTMRIsOc+RgjiYC3aFvaByjiC1FnOJDqK81MHEi/qvnyi+cLSSkaovir5F9tzE2uKn2y8Lf0hkIn/pNz83f3Urg8pd3tZaIQJw6g0fRdVa8yI2mgLKVu325NkNw013kADTbn7bDLqcMVqqwlhzJ/u2Rw+tPBuwALnW7Nj5ZL0fnH6FzVh+DFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fPMHRBbxRyZfFLPkb9Xfxig4sh7u30jHot51DUdfnKQ=;
 b=JL7A0iKywaW3S0Oi+iakrZ0ZExws4bgBW91KhI/mnvdgCI8gQABaCNQGFsUG7KUxiJHiu/+aos4nry28/IrQ8zfuaFd4AGuYxEdoK0jypIAlSag6pa+nivOsdRWjejTIXbTBw298V8ecHdxhS5SzabFDUH5xFKRLoMafREjXWdEt8sxG/tYqVn2CkndZgx4XyW167c/WhCw6/oDZydOuJSmMx02KNq8Ga2fQydxdeoLQCzghBiCCFmQzmjE5dv5f9jer4erja/aYP/MwUrwGTHPjhhQdgJZmHJn4tA0XbTNWRRrODS4J+9Jce/4ZZl33ZCI73O/ebYPlPf62YZFXSA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by DS7PR12MB5886.namprd12.prod.outlook.com
 (2603:10b6:8:79::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:54:18 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:54:18 +0000
Message-ID: <f9d822fa-cdd9-4838-9063-f4979c86a566@nvidia.com>
Date: Mon, 7 Dec 2026 14:54:10 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v5 2/4] xdp: Size zero-copy skbs from the data, not
 the frame size
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, intel-wired-lan@lists.osuosl.org,
 =?UTF-8?Q?Cl=C3=A9ment_Lecigne?= <clecigne@google.com>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Kurt Kanzenbach <kurt@linutronix.de>, Michal Kubiak <michal.kubiak@intel.com>
References: <20261207103558.3530745-1-bjorn@kernel.org>
 <20261207103558.3530745-3-bjorn@kernel.org>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <20261207103558.3530745-3-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0074.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::12) To CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22)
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|DS7PR12MB5886:EE_
X-MS-Office365-Filtering-Correlation-Id: 832b2ec1-2d1b-4166-97a3-08df546996a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|5023799004|4143699003|11063799006|261009223027099003|10067099003|921020|22082099003|18002099003|56012099006|261102123227099003|261028144727099003|261021123027099003|261026140227099003|261022105027099003|261022075727099003|261021135927099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	XgwlJGB+ILEvk+PjeKS0aimvPl6G3wC7RFkVTIH78lmT9cOFrxSNhM0KHPxo7QLgampMrS9+0XZEClRlSPavAD01/WY03JcmH8vCKgtWmYo1QgPafzHglKKZXok1vcGzpWJBtdmJ51TpUHovGv48J3QWFyiRkAeTwOVgBSlqTZeS5u82PxUrJqv11Fp5NNb2TtyO14rEs7D3JV3UTiexVKeKILBI9ZkWd4sdG5PnPznZTDfwlxv02uUJCtcxf1M5lLeKQee8Ue4NYuvsHWwSRIRHc0BARfsz1cg6HB8jMPSJmsPmGWVrdvb1W9Nav54Tv539njSjIdESbyU6IKOOcKhW9XxbjzGYGlBPYETO92pJrVcIO5Lwpr1yhLrMGTgKiUO6IjcLRoeCYXRmxqDk4nCPeoaV6dB/n9PTdmQv3KyVGjVBXLSIaDk+xuVusAYZxpty9sn5uZD+RP7L5kfn9veV/iLNXa735sNnzV7ocBtlIMhhZEKyxrQRsSUp+GmrmJ0EzCgiuNGtIfYkyrqkja7jMx6f9aYKR6sIg+6Os/hfLcxTA30ZJqFyVyYWm6Dm6tyRE8HlBvSqUjI2KWS3zVcTLJ5Oqf71tLaTcaBydGEJD2yH8SespusLJWrqV8KyeY5EztIGOhuHz6+woNihedSmW/NhjP3rDFKTzNHU4cNv0K3S1rOOWpw0c53SkPUl3ZzMvdWsViuDcTcQ1b4gdA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(5023799004)(4143699003)(11063799006)(261009223027099003)(10067099003)(921020)(22082099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(261021123027099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021135927099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VHlwVDdJT0FEUlpremVRQ1VwNnZlVy9IU1h2VkZQNU1QZzJGaEw0MkFkZ1Fq?=
 =?utf-8?B?SUh0dTV0VHJDWFkxZHRSWmhLVUM5ZGNyQ0daL29peGdmMklFL2M0cnBuakpH?=
 =?utf-8?B?VXhiUzcya0RZL1BBZlFQSXFpRUk4bDJnLzYyeDlPTGdkbmxvcENmNHF1SHdn?=
 =?utf-8?B?a1d0V20yMHFZMXh5aExDZTEyd3Vyd3hNQTEzaGYzMkhWZnhKbHZqeE5oNWNE?=
 =?utf-8?B?QXVGOS95YUxsRTlkc3dubE9jeHJSNDJ5R0UrM1pROFprM2dDZHV6Y1YwWTBq?=
 =?utf-8?B?MnVwYUFFSXNIb2t4NDl6ZEFVWEF3TDZhUDZ6cjBqMzFuM2lvZnRYUUkrYXA4?=
 =?utf-8?B?cHZldWZiSEhUQkVzY2gwNUxFSjRXcHh5R003cWUxdzhiQTBVd1gzc29UbWRv?=
 =?utf-8?B?dXFwMUlnWUgrbGFCSnBXYk5hOTRYZW5UeWtIZlBqRW5nc2hSWlhNR2p4YXFP?=
 =?utf-8?B?dUlLN2JXclF2UnVvSk9iVDFMTXBmaGU0VGlMaXpsNi8xdThQUGFERFM1YWQw?=
 =?utf-8?B?QStFVWh5RGxIV3YyeEJrUnd2eHpFeGRqdU5qVE1zOGJSSkhZa2VudzJFT0Q3?=
 =?utf-8?B?ejdkbW1ESWRzcmN6OHI4THBTNStZVTlIbUdvcENpZ0xkMkF4UUE1MldWaDBY?=
 =?utf-8?B?YURtNDFzbDIvbHh2UHJSVllQbzYxd3oydG9MSldrT3FlQitSUUllL0phbzlW?=
 =?utf-8?B?OW9aa05kTGsvVVYyTG90WGJ2UnFBOXFQL1k3RkViYlFUSjAwbTVWWTVaR25p?=
 =?utf-8?B?cmVPRXdHTzRjRVRsd0dZRjhyZVN3SEs5WjlBL2JLU3ZMUm9kc3FYT0NMeGQ5?=
 =?utf-8?B?cTFFVDB5TFNLd0o4cWltNGJTYkJsR3E1aWIzcGxaWFVYdzJPZW1sMzNIaDZk?=
 =?utf-8?B?SDVuMTlwc3hxSHlDM3VvbVlkRTJwNGsweThUb0hTa0VHMjIyNFVDNXRPQisr?=
 =?utf-8?B?VFNCbmpTZTZrb0NHaG42NXlMWTdDdzh6UGVWOVNnb04zL1NBMXRkWE1ZMURr?=
 =?utf-8?B?WlFpSUVFS0oyYjFTNmtGb0k4SFhwMmRrTWtMa0dzK3VmeE0rTWNOTTIvVHZn?=
 =?utf-8?B?YjJ1d0Z4WXRkcmUrRkdFMlRsbDR1Z3NXWmlHVFovbS80WVZsRkxnbmttTzVF?=
 =?utf-8?B?bk14bVZPUU5abXZycEpkTCtWOHZTb2JyR2ZUbkVrZUNXYjVtdDNtRnBsS1o0?=
 =?utf-8?B?Vnd4eVAvNmwycjlTLzl6aFp6VW5oWW5LaWVvNkhtK000NXNybXJja1NEc3J6?=
 =?utf-8?B?R3M2YjZ0cWZlMFd6ZkhlaThXMlN1OFovOE8zOUcwOTdDRXBBUzcwTThDR0c1?=
 =?utf-8?B?WHFjOEpZV3RoYmRqQVZvZkpwVDFHS0hOanEvdWFkZEZFNHRycCtPcTVMVVJQ?=
 =?utf-8?B?LzJVN0dqUFpYVUlIeDB2QnpJSE03SFY5aFYreFJBRXc5YmdMa0pmaFVIUGVx?=
 =?utf-8?B?by92RUk5Unl1RzB4aGtVbWljODRUUmhhbFZxOVNOR05OaGlJUEpQK01oSWp3?=
 =?utf-8?B?bmU2VXN5MzBzQ2pGd3VWbnJoTjlQQkFHYm5ZbVJpMnRtWmdvQkk2Y2dOMDZu?=
 =?utf-8?B?VHBLWEliVGRwYmZMWjdkSDlpVnFyRU1ydHlXMGsvK3drN2x6b1EvWnNYS3Vh?=
 =?utf-8?B?dDVZRGhiWENqdXlpRzlNMk1tc1h4Y3VubmN5R3NDYzJBS3lEMXBUT0x3bENL?=
 =?utf-8?B?MWUzNTZSbmJuZTc5K1FZNDFqMWlOaHh6bDNxY1g2QjJyVkpTRGpVUTY3WGJu?=
 =?utf-8?B?UEo5WHUvL2FmNlRoYVFsTlBoMmUwUCtlc3lRa0ZCdlk4ODVkZHUxQ3dsSG9i?=
 =?utf-8?B?SFZ2aXBEYmFoTnMvYmo0azBqVmFvdDFKeXpORGVxS2hlSnczTlJUL2pOZWs2?=
 =?utf-8?B?QWFuTWRDRnJ5TnZMQ3owYnZTc0lyd2tPd3VxL0JseExkNlFhMnYrUng4dVJh?=
 =?utf-8?B?YmwxcC94cDkzVFZodEcvYWIyOHMvY2VJeXl0cmE0YTYvZWxMQkJZTUpCWHZ3?=
 =?utf-8?B?RjJMaVRRZVd3VHN1bHZoeE13REZYZVhRRS9KZTd3MmdJL2E1YW9xbEZ4WTE5?=
 =?utf-8?B?ZDJCVWlUbm1VYzFrOTRKKzM3UThZejFyYWZ4UjRHZHl2d3FEak1pQ3JmQjAx?=
 =?utf-8?B?Z3M4eTV3ZkZ1blRHaEo3ODlyRWxsZmVRS1ltU0I2Zjd3OFJUYm9ZWG1CVU5O?=
 =?utf-8?B?YnhLUXd6QTBPU2hDOWdKdkY3R3Q3b2hiUjQ0TlNaVWFndFFxdGt3Rm9MYll2?=
 =?utf-8?B?WEpwOUlQcThsWS9oVjZ3elFxT05hTFhQOXBGY2FpZlRRUVRnQmFEUXllK29J?=
 =?utf-8?B?ZnVRa1hIN01iUURHSXBQUlNWU1VkbXNIU1NQS2wzcWQ4NlRsb3RqZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 832b2ec1-2d1b-4166-97a3-08df546996a6
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:54:18.7353
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fO8zfRfm7O5/dls7puyISFRXQx3gClB1MAhAo2FMqKQz67CkgmIJt2OsxBvIjOitZh77YEjGaM9JcENE/2GoNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5886

On 07.12.26 11:35, Björn Töpel wrote:
> xdp_build_skb_from_zc() gives the skb head the frame size of the XSk
> buffer, with the skb shared info at its end. Only multi-buffer pools
> reserve tailroom, so a device may fill a single-buffer XSk frame to its
> end. Packet data then overwrites the whole shared info of the new skb,
> 320 bytes on x86_64, its flags, frag list and destructor_arg included.
> With 2K chunks, no UMEM headroom and the default MTU, a 1514 byte frame
> that XDP passes on ice, idpf or gve needs 256 + 1514 + 320 = 2090 bytes
> and gets 2048, and the sender controls the first 48 bytes. The last
> patch of this series lets multi-buffer pools and bpf_xdp_adjust_tail()
> reach the end of the frame as well.
> 
> The copies of the head and the fragments also round the length up to
> 16 bytes, and read and write past the data, with 4K chunks past the
> end of the page.
> 
> Size the head from the data, and copy the exact length. Heads larger
> than a page come from kmalloc, not the page pool.
> 
> Found again by an AI code review agent, and the 2K case by reading the
> code. Reproduced out of tree, with a test module and the AF_XDP
> page-pool RFC on fbnic in QEMU.
> 
> Reported-by: Clément Lecigne <clecigne@google.com>
> Link: https://lore.kernel.org/bpf/20260629072300.1664622-1-clecigne@google.com/
> Fixes: 560d958c6c68 ("xsk: add generic XSk &xdp_buff -> skb conversion")
> Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>
> Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> Signed-off-by: Björn Töpel <bjorn@kernel.org>
> ---
>  net/core/xdp.c | 40 ++++++++++++++++++++++++++++------------
>  1 file changed, 28 insertions(+), 12 deletions(-)
> 

Acked-by: Dragos Tatulea <dtatulea@nvidia.com>

Thanks,
Dragos
